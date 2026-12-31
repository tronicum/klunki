import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:klunki_engine/klunki_engine.dart';
import 'package:klunki_net/klunki_net.dart';

import '../app/build_info.dart';
import 'game_clock.dart';
import 'game_transport.dart';

/// Connection state of a [NetworkTransport], for the pairing / reconnect UI.
enum NetConnectionState {
  /// Host: listening, no guest has joined yet.
  connecting,

  /// Both sides are connected (handshake done).
  connected,

  /// The other side went away (bye, socket closed, timeout). The host keeps
  /// listening; the guest can call [NetworkTransport.reconnect]. For the
  /// guest this follows [reconnecting] once the automatic reconnect gave up
  /// (KLD-120).
  peerMissing,

  /// Guest: reconnecting ([NetworkTransport.reconnect], or the automatic
  /// reconnect with retries, KLD-120). Host through a relay: coming back to
  /// the room after its relay connection dropped (KLD-120).
  reconnecting,

  /// The transport was disposed.
  closed,
}

/// Which end of the session this device is.
enum NetRole { host, guest }

/// A [GameTransport] for two devices on one network, on top of `klunki_net`.
/// One local player per device: [localPlayers] is `{me}`, so a
/// `GameController` never raises `needsHandover` and `canAct` is true only on
/// the device whose player is to move.
///
/// - [game] is the net session's engine ([KlunkiHost.game] /
///   [KlunkiGuest.game]); after a guest reconnect ([Resynced]) it is the new
///   replayed instance.
/// - [moves] / [accepted] mirror the session's accepted log with the
///   protocol indexes and each move's [GameEvent] as the net layer reports
///   it (the host's engine, or the guest's).
/// - Hidden-information games (KLD-064): on the guest, [game] is a read-only
///   view (e.g. `SchiffeView`) with only what this player may know, and the
///   moves and events of the opponent are redacted ([fullInformation] is
///   false). When the game is over the guest checks the host's reveal
///   ([verification]).
/// - [accepted] is a synchronous broadcast stream; for an accepted [submit]
///   the listeners have seen the move before the future completes.
///
/// Restart is not supported over the network (the host owns the session);
/// a `GameController` for this transport should not call `restart`.
///
/// A chess game with a clock (KLD-126, [ClockedTransport]): [clock] is the
/// host's authoritative clock on the host and the guest's local copy on the
/// guest; the pause by agreement goes through [submit] like any move.
///
/// A table of 3–4 players (KLD-088 step 4, [table]): the host is seat 0, the
/// guests sit at seats 1–3 ([seat], [seats]). The game starts when every
/// seat is taken ([started]); a guest that is away pauses it ([paused]).
/// [localPlayers] then has one placeholder entry (seats 2 and 3 have no
/// [Player]); read [seat]. On the host [connection] is
/// [NetConnectionState.connected] only while every seat is here
/// ([NetConnectionState.connecting] before the start,
/// [NetConnectionState.peerMissing] while a guest is away).
class NetworkTransport implements GameTransport, ClockedTransport {
  final NetRole role;
  final KlunkiHost? _host;
  final KlunkiGuest? _guest;

  final List<AcceptedMove> _moves = [];
  final StreamController<AcceptedMove> _accepted = StreamController<AcceptedMove>.broadcast(sync: true);
  final ValueNotifier<NetConnectionState> _state;
  final StreamController<NetConnectionState> _stateChanges = StreamController<NetConnectionState>.broadcast();
  late final StreamSubscription<NetEvent> _netSub;
  String? _peerName;
  String? _lastDisconnectReason;
  bool _disposed = false;
  Future<void>? _closing;

  /// Guest (KLD-120): reconnect by itself after the connection dropped.
  final bool autoReconnect;

  /// Guest (KLD-120): how long the automatic reconnect keeps trying before
  /// it shows the manual "Neu verbinden" button.
  final Duration reconnectFor;
  Future<void>? _autoLoop;
  GuestReconnector? _reconnector;
  Object? _reconnectError;
  PauseClock? _away; // running while the app is in the background

  NetworkTransport._host(KlunkiHost host)
      : role = NetRole.host,
        autoReconnect = false,
        reconnectFor = Duration.zero,
        _host = host,
        _guest = null,
        _state = ValueNotifier(_hostState(host)),
        _peerName = host.guestName {
    _init(host.events);
  }

  NetworkTransport._guest(KlunkiGuest guest, {this.autoReconnect = true, this.reconnectFor = defaultReconnectFor})
      : role = NetRole.guest,
        _host = null,
        _guest = guest,
        _state = ValueNotifier(guest.connected ? NetConnectionState.connected : NetConnectionState.peerMissing),
        _peerName = guest.hostName {
    _init(guest.events);
  }

  /// Starts hosting [config] on [port] (0 = ephemeral; read [port]). The host
  /// plays A, the guest B. [address] defaults to all IPv4 interfaces.
  /// Browser guests join over WebSocket on [wsPort] (0 = ephemeral, read
  /// [wsPort]; null = TCP only). Throws a `SocketException` if a port is taken.
  static Future<NetworkTransport> host(
    GameConfig config, {
    String name = 'Host',
    int port = 0,
    int? wsPort = 0,
    Object? address,
    Duration pingInterval = const Duration(seconds: 2),
    Duration timeout = const Duration(seconds: 10),
    Duration countdownTick = const Duration(seconds: 1),
  }) async {
    final host = await KlunkiHost.start(config,
        port: port,
        wsPort: wsPort,
        name: name,
        address: address,
        pingInterval: pingInterval,
        timeout: timeout,
        compat: appBuildCompat(),
        countdownTick: countdownTick);
    return NetworkTransport._host(host);
  }

  /// Joins the host at [host]:[port]. [token] rejoins an earlier session
  /// (see [token]). Throws [NetException] if the handshake fails.
  static Future<NetworkTransport> join(
    Object host,
    int port, {
    String name = 'Guest',
    String? token,
    Duration pingInterval = const Duration(seconds: 2),
    Duration timeout = const Duration(seconds: 10),
    bool autoReconnect = true,
    Duration reconnectFor = defaultReconnectFor,
  }) async {
    final guest = await KlunkiGuest.connect(host, port,
        name: name, token: token, pingInterval: pingInterval, timeout: timeout, compat: appBuildCompat());
    return NetworkTransport._guest(guest, autoReconnect: autoReconnect, reconnectFor: reconnectFor);
  }

  /// Joins the host over WebSocket at [url] (`ws://host:wsPort`, e.g.
  /// `JoinPayload.webSocketUri`). This is how the browser (PWA) joins; it
  /// also works natively. Throws [NetException] if the handshake fails.
  static Future<NetworkTransport> joinWebSocket(
    Uri url, {
    String name = 'Guest',
    String? token,
    Duration pingInterval = const Duration(seconds: 2),
    Duration timeout = const Duration(seconds: 10),
    bool autoReconnect = true,
    Duration reconnectFor = defaultReconnectFor,
  }) async {
    final guest = await KlunkiGuest.connectWebSocket(url,
        name: name, token: token, pingInterval: pingInterval, timeout: timeout, compat: appBuildCompat());
    return NetworkTransport._guest(guest, autoReconnect: autoReconnect, reconnectFor: reconnectFor);
  }

  /// Hosts [config] through the relay at [relayUrl] (`ws://host:port/relay`,
  /// KLD-057): completes once the relay assigned a room code ([roomCode]).
  /// The host plays A. Web-safe (this is how a browser hosts). Throws
  /// [NetException] if the relay cannot be reached or refuses.
  /// [clubCode]: for a relay that requires one (KLD-112).
  static Future<NetworkTransport> hostRelay(
    GameConfig config,
    Uri relayUrl, {
    String name = 'Host',
    Duration pingInterval = const Duration(seconds: 2),
    Duration timeout = const Duration(seconds: 10),
    String? clubCode,
    Duration countdownTick = const Duration(seconds: 1),
  }) async {
    final host = await KlunkiHost.startRelay(config, relayUrl,
        name: name,
        pingInterval: pingInterval,
        timeout: timeout,
        compat: appBuildCompat(),
        clubCode: clubCode,
        countdownTick: countdownTick);
    return NetworkTransport._host(host);
  }

  /// Joins room [code] on the relay at [relayUrl] (KLD-057). Throws
  /// [ArgumentError] for a malformed code and [NetException] if the relay
  /// refuses (`relay: no room with code …`, `… is full`) or the handshake fails.
  static Future<NetworkTransport> joinRelay(
    Uri relayUrl,
    String code, {
    String name = 'Guest',
    String? token,
    Duration pingInterval = const Duration(seconds: 2),
    Duration timeout = const Duration(seconds: 10),
    String? clubCode,
    bool autoReconnect = true,
    Duration reconnectFor = defaultReconnectFor,
  }) async {
    final guest = await KlunkiGuest.connectRelay(relayUrl, code,
        name: name,
        token: token,
        pingInterval: pingInterval,
        timeout: timeout,
        compat: appBuildCompat(),
        clubCode: clubCode);
    return NetworkTransport._guest(guest, autoReconnect: autoReconnect, reconnectFor: reconnectFor);
  }

  final ClockNotifier _clockChanges = ClockNotifier();
  StreamSubscription<ChessClockSnapshot>? _clockSub;

  @override
  ChessClock? get clock => _host != null ? _host.clock : _guest!.clock; // no clock: null, also on the host

  @override
  int clockNow() => _host != null ? _host.clockNow() : _guest!.clockNow();

  @override
  Listenable get clockChanges => _clockChanges;

  void _init(Stream<NetEvent> events) {
    _netSub = events.listen(_onNetEvent);
    _clockSub = (_host?.clockUpdates ?? _guest!.clockUpdates).listen((_) {
      if (!_disposed) _clockChanges.changed();
    });
    _catchUp(); // the snapshot (guest) or a resumed log (host)
  }

  // ---- GameTransport ------------------------------------------------------

  @override
  GameConfig get config => _host?.config ?? _guest!.config;

  /// This device's player. At a [table] seat 2 or 3 has no [Player]: a
  /// placeholder ([Player.b]); read [seat].
  Player get me => table ? (seat == 0 ? Player.a : Player.b) : _host?.me ?? _guest!.me;

  /// This device's seat: [me]'s index, or its seat at a [table] (the host
  /// is seat 0).
  int get seat => _host != null ? _host.me.index : _guest!.seat;

  /// A table of 3–4 players (KLD-088 step 4).
  bool get table => _host?.table ?? _guest!.table;

  /// A [table]'s seats (seat 0 is the host) with names and who is here;
  /// empty for two players.
  List<TableSeat> get seats => _host?.seats ?? _guest!.seats;

  /// A [table]: every seat was taken, the game runs. Always true for two.
  bool get started => _host?.started ?? _guest!.started;

  /// A [table] waits for a guest that is away: nobody can move.
  bool get paused => _host?.paused ?? _guest!.paused;

  /// A [table] whose seats are all taken counts down to the start (the
  /// host decides): the steps left, 5 … 1; null otherwise.
  int? get countdown {
    final host = _host;
    return host != null ? host.countdown : _guest!.countdown;
  }

  /// Test hook: the host of a [table] takes the next countdown step now.
  @visibleForTesting
  void debugAdvanceCountdown() => _host?.debugAdvanceCountdown();

  /// Host of a [table]: lets the guest at [seat], which is away, leave the
  /// game (its resign; the others play on). False if not possible.
  bool resignAwaySeat(int seat) {
    final host = _host;
    return host != null && host.resignAwaySeat(seat) == null;
  }

  @override
  Set<Player> get localPlayers => {me};

  @override
  Game get game => _host?.game ?? _guest!.game;

  @override
  bool get fullInformation => !(_guest?.redacted ?? false);

  @override
  List<AcceptedMove> get moves => List.unmodifiable(_moves);

  @override
  Stream<AcceptedMove> get accepted => _accepted.stream;

  @override
  Future<SubmitResult> submit(Map<String, dynamic> move) async {
    if (_disposed) return const SubmitResult.rejected(RejectReason.disconnected);
    if (game.isOver) return const SubmitResult.rejected(RejectReason.gameOver);
    // Either player may resign at any time (KLD-065): [Game.playerOf]; at a
    // table the seat the move names ([SeatGame.seatOfMove]).
    final g = game;
    try {
      final mover = table ? (g as SeatGame).seatOfMove(move) : g.playerOf(move).index;
      if (mover != seat) return const SubmitResult.rejected(RejectReason.notYourTurn);
    } catch (_) {
      return const SubmitResult.rejected(RejectReason.illegal);
    }
    try {
      jsonEncode(move); // a non-JSON move would break the guest's connection
    } on JsonUnsupportedObjectError {
      return const SubmitResult.rejected(RejectReason.illegal);
    }

    final host = _host;
    final String? reason;
    final int index;
    if (host != null) {
      index = host.moves.length;
      reason = host.submitLocal(move);
    } else {
      final guest = _guest!;
      index = guest.moves.length;
      reason = await guest.submit(move);
    }
    if (reason != null) return SubmitResult.rejected(mapReason(reason));
    if (_disposed) return const SubmitResult.rejected(RejectReason.disconnected);
    _catchUp();
    if (index >= _moves.length) return const SubmitResult.rejected(RejectReason.disconnected);
    return SubmitResult.accepted(_moves[index]);
  }

  /// Maps a `klunki_net` rejection reason to a [RejectReason].
  @visibleForTesting
  static RejectReason mapReason(String reason) {
    if (reason == 'not your turn' || reason.startsWith('stale index') || reason.startsWith('index ahead')) {
      // A stale/ahead index means the log moved under us: not our turn there.
      return RejectReason.notYourTurn;
    }
    if (reason == 'game is over' || reason == 'time is up') return RejectReason.gameOver;
    // A table waits for a guest that is away (KLD-088).
    if (reason == 'not connected' || reason == 'disconnected' || reason == 'waiting for players') {
      return RejectReason.disconnected;
    }
    return RejectReason.illegal; // 'illegal move', 'move is not JSON', anything else
  }

  /// How long a guest keeps reconnecting by itself (KLD-120): as long as a
  /// relay keeps a room for a host that is away.
  static const Duration defaultReconnectFor = Duration(minutes: 5);

  /// Says `bye` and closes the session (fire and forget; await [close] to
  /// wait for it). Afterwards [submit] rejects with [RejectReason.disconnected].
  @override
  void dispose() {
    close();
  }

  /// Like [dispose], but completes once the session is closed.
  Future<void> close() {
    final closing = _closing;
    if (closing != null) return closing;
    _disposed = true;
    _reconnector?.stop();
    _netSub.cancel();
    _clockSub?.cancel();
    _setState(NetConnectionState.closed);
    _accepted.close();
    _stateChanges.close();
    return _closing = (_host != null ? _host.close() : _guest!.close()).catchError((Object _) {});
  }

  // ---- Network specifics --------------------------------------------------

  /// Current connection state.
  ValueListenable<NetConnectionState> get connection => _state;

  /// Connection state changes (the current value is in [connection]).
  Stream<NetConnectionState> get connectionChanges => _stateChanges.stream;

  /// The other side's player name (guest name on the host, host name on the
  /// guest), cleaned by `klunki_net` (the peer's mark if it sent none); null
  /// until a guest joined.
  String? get peerName => _peerName;

  /// This device's player name as sent to the other side (KLD-056), cleaned;
  /// the own mark if it is empty.
  String get localName {
    final n = _host?.name ?? _guest!.name;
    return n.isEmpty ? (me == Player.a ? 'X' : 'O') : n;
  }

  /// The relay room's code (host or guest through a relay), else null.
  String? get roomCode => _host != null ? _host.roomCode : _guest!.roomCode;

  /// The relay endpoint (host or guest through a relay), else null.
  Uri? get relayUrl => _host != null ? _host.relayUrl : _guest!.relayUrl;

  /// Host through a relay: why the room was lost (relay restart, idle
  /// expiry, network loss; a `relay: …` message), else null. The session
  /// cannot continue in that room.
  String? get roomLost => _roomLost.value;
  final ValueNotifier<String?> _roomLost = ValueNotifier(null);

  /// Guest of a hidden-information game: the end-of-game check of the
  /// host's reveal (KLD-064). [Verification.notNeeded] on the host and for
  /// games without hidden information.
  ValueListenable<Verification> get verification => _verification;
  late final ValueNotifier<Verification> _verification =
      ValueNotifier(_guest?.verification ?? Verification.notNeeded);

  /// The host's reveal did not confirm the game ([verification] failed).
  bool get verificationFailed => _verification.value == Verification.failed;

  /// Host: the last guest that was refused because its build does not fit
  /// this one (KLD-085), else null. The host keeps waiting for another.
  ValueListenable<VersionMismatch?> get refusedGuest => _refusedGuest;
  final ValueNotifier<VersionMismatch?> _refusedGuest = ValueNotifier(null);

  /// Fires on every [connection] change, when the room is lost
  /// ([roomLost]), when [verification] changes and when a guest is refused
  /// ([refusedGuest]); for UI that shows them.
  late final Listenable changes = Listenable.merge([_state, _roomLost, _verification, _refusedGuest, _lobby]);

  /// A [table]'s seats changed (someone sat down, left, went away or came
  /// back, the game started): counts up. Also part of [changes].
  ValueListenable<int> get lobby => _lobby;
  final ValueNotifier<int> _lobby = ValueNotifier(0);

  /// The host's [connection] at a table: connected only while every seat is
  /// here.
  static NetConnectionState _hostState(KlunkiHost host) {
    if (!host.table) return host.guestConnected ? NetConnectionState.connected : NetConnectionState.connecting;
    if (host.guestConnected) return NetConnectionState.connected;
    return host.started ? NetConnectionState.peerMissing : NetConnectionState.connecting;
  }

  /// Reason of the most recent disconnect, if any.
  String? get lastDisconnectReason => _lastDisconnectReason;

  /// Guest (KLD-120): why the automatic reconnect gave up early (e.g. a
  /// [NetException] with a version mismatch, the seat is taken, the room is
  /// gone), else null.
  Object? get reconnectError => _reconnectError;

  /// Host: the listening TCP port.
  int? get port => _host?.port;

  /// Host: the WebSocket port for browser guests (advertise it as `w=` in the
  /// join payload and `ws` in the TXT record), or null if disabled.
  int? get wsPort => _host?.wsPort;

  /// Guest: the rejoin token from the host (pass it to [join] to rejoin from
  /// a fresh transport).
  String? get token => _guest?.token;

  /// Guest only: reconnects after a disconnect. The snapshot is replayed by
  /// the net layer; [game] becomes the new instance and the moves missed
  /// while away are emitted on [accepted], in order, exactly once.
  /// Throws [NetException] if the handshake fails (state goes back to
  /// [NetConnectionState.peerMissing]).
  Future<void> reconnect() async {
    final guest = _guest;
    if (guest == null) throw StateError('only a guest can reconnect');
    if (_disposed) throw StateError('transport is disposed');
    _setState(NetConnectionState.reconnecting);
    try {
      await guest.reconnect();
    } catch (_) {
      if (!_disposed) _setState(NetConnectionState.peerMissing);
      rethrow;
    }
    if (_disposed) return;
    _peerName = guest.hostName ?? _peerName;
    _catchUp();
    _setState(guest.connected ? NetConnectionState.connected : NetConnectionState.peerMissing);
  }

  // ---- Locked phone, app in the background (KLD-120) ---------------------

  /// The app went to the background (`AppLifecycleState.hidden` /
  /// `paused`; on a phone: locked or switched away). Nothing is closed:
  /// iOS suspends the app soon, and [appResumed] picks up from there.
  void appPaused() {
    _away ??= PauseClock();
  }

  /// The app is in the foreground again. After a pause of at least
  /// [pauseMakesStale] the connections are not trusted (the system may
  /// have dropped them without a word, and the other side gave up on us
  /// after its timeout): the host listens again (LAN) or comes back to its
  /// relay room at once, the guest reconnects at once. Waiting for the
  /// keepalive to notice would cost another timeout (KLD-120).
  void appResumed() {
    final away = _away?.elapsed ?? Duration.zero;
    _away = null;
    if (_disposed) return;
    final host = _host;
    if (host != null) {
      unawaited(host.resume(away: away).catchError((Object _) {}));
      return;
    }
    final guest = _guest!;
    if (guest.connected) {
      if (away >= pauseMakesStale) _startAutoReconnect(force: true);
    } else if (_shouldReconnect(_lastDisconnectReason ?? '')) {
      // Not after the host left for good or the relay closed the room
      // (KLD-135): the "left" banner stays, no reconnect spinner.
      _startAutoReconnect();
    }
  }

  /// Guest: (re)starts the automatic reconnect, or skips its current wait.
  void _startAutoReconnect({bool force = false}) {
    if (!autoReconnect || _disposed || _guest == null) return;
    if (_autoLoop != null) {
      _reconnector?.wake();
      return;
    }
    _autoLoop = _runAutoReconnect(force: force).whenComplete(() => _autoLoop = null);
  }

  /// Retries [KlunkiGuest.reconnect] ([GuestReconnector]) for
  /// [reconnectFor], while [connection] shows [NetConnectionState.reconnecting].
  /// Stops early when retrying cannot help ([reconnectRetryable]).
  Future<void> _runAutoReconnect({required bool force}) async {
    final guest = _guest!;
    _reconnectError = null;
    _setState(NetConnectionState.reconnecting);
    final reconnector = _reconnector = GuestReconnector(guest, within: reconnectFor);
    final result = await reconnector.run(force: force);
    _reconnector = null;
    if (_disposed) return;
    if (result.connected) {
      _peerName = guest.hostName ?? _peerName;
      _catchUp();
    }
    if (result.error case final e?) {
      _reconnectError = e;
      if (e is NetException) _lastDisconnectReason = e.message;
    }
    _setState(guest.connected ? NetConnectionState.connected : NetConnectionState.peerMissing);
  }

  /// Whether a disconnect [reason] is worth reconnecting after: not when
  /// the host said goodbye or the relay closed the room.
  static bool _shouldReconnect(String reason) => !reason.startsWith('peer left') && !reason.startsWith('relay:');

  void _onNetEvent(NetEvent e) {
    if (_disposed) return;
    switch (e) {
      case LobbyChanged():
        _peerName = _host?.guestName ?? _peerName;
        _lobby.value++;
        if (_host != null) _setState(_hostState(_host));
      case PeerConnected(seat: int()):
        _refusedGuest.value = null; // a table's guest: [LobbyChanged] follows
      case PeerDisconnected(seat: int(), :final reason):
        _lastDisconnectReason = reason; // a table's guest away: [LobbyChanged] follows
      case PeerConnected(:final name):
        _peerName = name;
        _refusedGuest.value = null;
        _setState(NetConnectionState.connected);
      case PeerDisconnected(:final reason):
        _lastDisconnectReason = reason;
        // A disconnect of the old connection during reconnect() is expected.
        if (_state.value != NetConnectionState.reconnecting) {
          _setState(NetConnectionState.peerMissing);
          if (role == NetRole.guest && _shouldReconnect(reason)) _startAutoReconnect();
        }
      case RoomReconnecting():
        _setState(NetConnectionState.reconnecting);
      case RoomReconnected():
        final host = _host!;
        _setState(host.table
            ? _hostState(host)
            : host.guestConnected
                ? NetConnectionState.connected
                : NetConnectionState.peerMissing);
      case MoveAccepted():
      case Resynced():
        _catchUp();
      case NetError(:final message) when role == NetRole.host && message.startsWith('relay'):
        _lastDisconnectReason = message;
        _roomLost.value = message;
        _setState(NetConnectionState.peerMissing);
      case IncompatiblePeer(:final mismatch):
        _refusedGuest.value = mismatch;
      case GameVerified() || VerificationFailed():
        _verification.value = _guest?.verification ?? Verification.notNeeded;
      case MoveRejected():
      case NetError():
        break;
    }
  }

  /// Brings [_moves] up to the session's log: every net entry with an index
  /// we have not emitted yet is appended and emitted, with its event.
  /// Reading the log instead of the event payloads makes this idempotent and
  /// immune to events emitted before we subscribed.
  void _catchUp() {
    if (_disposed) return;
    final log = _host?.entries ?? _guest!.entries;
    while (_moves.length < log.length) {
      final index = _moves.length;
      final net = log[index];
      final event = net.event;
      if (event == null) throw StateError('accepted move #$index of $config has no event');
      final move = Map<String, dynamic>.unmodifiable(net.move);
      // A table's seats 2 and 3 have no Player (AcceptedMove: Player.a, read seat).
      final entry = AcceptedMove(
          index: index, player: net.seat < 2 ? net.player : Player.a, seat: net.seat, move: move, event: event);
      _moves.add(entry);
      _accepted.add(entry);
    }
  }

  void _setState(NetConnectionState s) {
    if (_state.value == s) return;
    _state.value = s;
    if (!_stateChanges.isClosed) _stateChanges.add(s);
  }
}
