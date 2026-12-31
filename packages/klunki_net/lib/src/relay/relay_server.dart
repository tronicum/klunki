import 'dart:async';
import 'dart:io';
import 'dart:math';

import '../channel/channel.dart' show maxMessageLength;
import 'club_codes.dart';
import 'relay_limits.dart';
import 'relay_protocol.dart';

/// The Klunki relay (`klunki relay`): rooms with short codes that join one
/// host and one guest, plus optional static serving of the built PWA. Runs
/// no game logic; see PROTOCOL.md, "Relay".
///
/// - `GET /relay?create&guests=N` (N = 2–3, KLD-088): a **table room** for
///   up to N guests at once. Guest lines reach the host wrapped as
///   `relay.from {peer, line}`, the host answers with `relay.to {peer,
///   line}`; `relay.peer`, `relay.left` and `relay.kick` name the `peer`.
///
/// - `GET /relay?create` (WebSocket): opens a room; the host gets
///   `relay.room {code}`, later `relay.peer` when a guest joined and
///   `relay.left` when that guest's connection ended (the room stays open,
///   so the guest can rejoin with the same code).
/// - `GET /relay?join=CODE` (WebSocket): joins the room; unknown code or a
///   guest already present: `relay.error`, then close.
/// - Between `relay.peer` and the end, every text frame is forwarded
///   unchanged to the other side. Relay control lines from the guest are
///   refused (`relay.error`, close), so a guest cannot impersonate the relay.
/// - The host leaving (or the room expiring) closes the room: the guest gets
///   `relay.closed`, then the connection is closed. Leaving means a clean
///   close (WebSocket close code 1000, or none). A host connection that
///   drops otherwise (a locked phone, lost Wi-Fi, no answer to the relay's
///   ping; KLD-120) only makes the host *away*: the guest's connection is
///   closed (no message), joins get `relay.error {error: "host-away"}`, and
///   for [hostGrace] the host can come back with `?resume=CODE&key=KEY`
///   (the key came with `relay.room`). Then it gets `relay.room` again and
///   the guest can rejoin. A host that does not come back in time closes
///   the room (`host left`).
/// - Anything else on `/relay` without a WebSocket upgrade: `426`. With
///   [webRoot], other paths serve files from it (GET/HEAD only).
/// - With [clubCodes] (KLD-112, `--codes FILE`) the relay is gated: every
///   WebSocket must carry a current club code (`&club=CODE`), checked before
///   anything else, so a refused client learns nothing about rooms.
/// - Limits against one client using up the relay (KLD-136): bytes per
///   message on the socket ([maxLineLength]), open rooms per address
///   ([maxRoomsPerAddress]) and unknown room codes per address
///   ([joinStrikes]). Addresses come from the connection, or from
///   `X-Forwarded-For` when the connection is from one of [trustedProxies].
class RelayServer {
  final HttpServer _http;
  final MeteredServerSocket _socket;

  /// Directory the PWA is served from, or null (then only `/relay`).
  final Directory? webRoot;
  final String? _webRootPath; // resolved, without trailing separator

  /// A room with no forwarded frame for this long is closed.
  final Duration idleTimeout;

  /// Longest accepted frame, in UTF-16 code units (≈ bytes for JSON).
  final int maxLineLength;

  /// Most rooms open at once; further `create`s get `relay.error`.
  final int maxRooms;

  /// Most rooms open at once that were opened from one address (KLD-136,
  /// see [addressKey]); 0: no limit.
  final int maxRoomsPerAddress;

  /// Unknown room codes per address (KLD-136): after [ClubStrikes.limit]
  /// joins (or host resumes) that named no open room within its window,
  /// that address gets `relay.error {error: "join-limit"}` for every join
  /// and resume, also with a valid code, until the window has passed.
  final ClubStrikes joinStrikes;

  /// Reverse proxies whose `X-Forwarded-For` names the client (KLD-136);
  /// null: the connection's address counts, the header is ignored.
  final TrustedProxies? trustedProxies;

  /// How long a room waits for a host whose connection dropped (KLD-120);
  /// zero closes the room at once, like before.
  final Duration hostGrace;

  /// The club codes of a gated relay (KLD-112), or null: an open relay.
  final ClubCodes? clubCodes;
  final ClubStrikes _strikes;

  /// One line per room event (opened, guest in/out, host away/back, closed
  /// with its reason), e.g. the relay terminal; null: quiet. Room codes and
  /// WebSocket close codes only, no addresses.
  final void Function(String line)? log;

  final Duration? _pingInterval;
  final Random _random;
  final Map<String, _Room> _rooms = {};
  late final Timer _sweeper;
  bool _closed = false;

  /// What the meter on each WebSocket connection allows ([ByteMeter]).
  final Expando<ByteMeter> _meters = Expando();

  RelayServer._(this._http, this._socket, this.webRoot, this._webRootPath, this.idleTimeout, this.maxLineLength,
      this.maxRooms, this.maxRoomsPerAddress, this.joinStrikes, this.trustedProxies, this._pingInterval, this._random,
      this.clubCodes, this._strikes, this.hostGrace, this.log) {
    var shortest = idleTimeout;
    if (hostGrace > Duration.zero && hostGrace < shortest) shortest = hostGrace;
    final period = Duration(microseconds: (shortest.inMicroseconds ~/ 4).clamp(10000, 30000000));
    _sweeper = Timer.periodic(period, (_) => _sweep());
    _http.listen(_onRequest);
  }

  /// Binds the relay on [port] (0 = ephemeral, read [port] afterwards) at
  /// [address] (default: all interfaces, IPv6 and IPv4 dual-stack, so a
  /// `<name>.local` that resolves to an IPv6 address works as well as the
  /// IPv4 LAN address; IPv4 only where the system has no IPv6).
  ///
  /// [webRoot]: serve this directory (a built PWA) on every path but
  /// `/relay`. [pingInterval]: WebSocket-level pings that detect vanished
  /// peers (null = off). [random] picks room codes (tests pass a seeded one).
  /// [clubCodes]: require a club code (KLD-112); [clubStrikes] limits wrong
  /// codes per address (default: 10 per 10 minutes). [hostGrace]: how long
  /// a room waits for its host after the host's connection dropped (KLD-120).
  /// [log]: see [RelayServer.log]. [maxRoomsPerAddress], [joinStrikes]
  /// (default: 20 unknown codes per 10 minutes) and [trustedProxies]: the
  /// per-address limits of KLD-136.
  static Future<RelayServer> start({
    int port = defaultRelayPort,
    Object? address,
    Directory? webRoot,
    Duration idleTimeout = const Duration(minutes: 10),
    int maxLineLength = maxMessageLength,
    int maxRooms = 500,
    int maxRoomsPerAddress = 20,
    ClubStrikes? joinStrikes,
    TrustedProxies? trustedProxies,
    Duration? pingInterval = const Duration(seconds: 20),
    Random? random,
    ClubCodes? clubCodes,
    ClubStrikes? clubStrikes,
    Duration hostGrace = const Duration(minutes: 5),
    void Function(String line)? log,
  }) async {
    String? rootPath;
    if (webRoot != null) {
      if (!webRoot.existsSync()) throw ArgumentError.value(webRoot.path, 'webRoot', 'no such directory');
      rootPath = webRoot.absolute.resolveSymbolicLinksSync();
      if (rootPath.length > 1 && rootPath.endsWith(Platform.pathSeparator)) {
        rootPath = rootPath.substring(0, rootPath.length - 1);
      }
    }
    final socket = MeteredServerSocket(await _bind(address, port));
    final http = HttpServer.listenOn(socket);
    http.autoCompress = false;
    return RelayServer._(
        http,
        socket,
        webRoot,
        rootPath,
        idleTimeout,
        maxLineLength,
        maxRooms,
        maxRoomsPerAddress,
        joinStrikes ?? ClubStrikes(limit: 20),
        trustedProxies == null || trustedProxies.isEmpty ? null : trustedProxies,
        pingInterval,
        random ?? Random.secure(),
        clubCodes,
        clubStrikes ?? ClubStrikes(),
        hostGrace,
        log);
  }

  int get port => _http.port;

  /// Number of open rooms (for tests and logs).
  int get roomCount => _rooms.length;

  /// Closes every room (`relay.closed "relay shutting down"`) and stops.
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    _sweeper.cancel();
    for (final room in _rooms.values.toList()) {
      room.shutDown('relay shutting down');
    }
    await _http.close(force: true);
    await _socket.close();
  }

  /// Longest frame dart:io accepts, in bytes: a line of the longest kind
  /// (a table host's wrapped line) in UTF-8, 3 bytes per code unit at most.
  /// A longer frame fails as soon as its header is read (KLD-136).
  int get _maxFrameBytes => 3 * (2 * maxLineLength + 1024);

  /// Most bytes a WebSocket connection may send between two messages: one
  /// longest frame plus room for frame headers and pongs. A message split
  /// into many frames is cut here, before dart:io buffers it.
  int get _maxPendingBytes => _maxFrameBytes + 64 * 1024;

  /// The address [request]'s client counts as for the per-address limits.
  String _clientKey(HttpRequest request) {
    final peer = request.connectionInfo?.remoteAddress;
    if (peer == null) return '?';
    final proxies = trustedProxies;
    return addressKey(proxies == null ? peer : proxies.clientOf(peer, request.headers['x-forwarded-for']));
  }

  /// A complete message arrived on [ws]: its meter starts again.
  void _delivered(WebSocket ws) => _meters[ws]?.delivered();

  /// What happens when [ws] sends more than [_maxPendingBytes] without
  /// finishing a message (before its socket is cut).
  void _onOverflow(WebSocket ws, void Function() action) => _meters[ws]?.onOver = action;

  // ------------------------------------------------------------------ HTTP

  /// Every request ends here: an error in one request (a malformed
  /// percent escape in its query or path throws a [FormatException] when
  /// parsed) answers that request and never reaches the zone, where it
  /// would stop the whole relay with every room (KLD-133).
  Future<void> _onRequest(HttpRequest request) async {
    try {
      await _route(request);
    } on FormatException {
      _fail(request, HttpStatus.badRequest, 'Bad request.\n');
    } catch (_) {
      _fail(request, HttpStatus.internalServerError, 'Internal error.\n');
    }
  }

  /// Answers [request] with [status] if it has not been answered yet.
  static void _fail(HttpRequest request, int status, String body) {
    try {
      _plain(request, status, body);
    } catch (_) {
      // Headers already sent or the socket taken by an upgrade: drop it.
      try {
        request.response.close().catchError((_) {});
      } catch (_) {}
    }
  }

  Future<void> _route(HttpRequest request) async {
    final path = request.uri.path;
    if (path == relayPath || path == '$relayPath/') return _onRelayRequest(request);
    if (_webRootPath != null) return _serveStatic(request);
    _plain(request, HttpStatus.notFound, 'Klunki relay: connect a WebSocket to $relayPath.\n');
  }

  Future<void> _onRelayRequest(HttpRequest request) async {
    if (!WebSocketTransformer.isUpgradeRequest(request)) {
      request.response.headers.set(HttpHeaders.upgradeHeader, 'websocket');
      return _plain(request, HttpStatus.upgradeRequired,
          'Klunki relay: connect a WebSocket (?create to host, ?join=CODE to join).\n');
    }
    // Parsed before the upgrade: a malformed query is a plain 400.
    final query = request.uri.queryParameters;
    final client = _clientKey(request);
    final meter = _socket.meterOf(request.connectionInfo);
    final WebSocket ws;
    try {
      ws = await WebSocketTransformer.upgrade(request, maxPayloadLength: _maxFrameBytes);
    } catch (_) {
      return; // a broken upgrade request: dart:io already answered it
    }
    if (meter != null) {
      meter.limit = _maxPendingBytes;
      _meters[ws] = meter;
    }
    ws.pingInterval = _pingInterval;
    if (_closed) return _refuse(ws, 'relay shutting down');
    if (clubCodes != null) {
      if (!await _clubAdmits(ws, client, query[relayClubParam])) return;
      if (_closed) return _refuse(ws, 'relay shutting down');
    }
    if (query.containsKey('create')) return _create(ws, client, query[relayGuestsParam]);
    final join = query['join'];
    if (join != null) return _join(ws, client, join);
    final resume = query[relayResumeParam];
    if (resume != null) return _resume(ws, client, resume, query[relayKeyParam] ?? '');
    _refuse(ws, 'bad request: use ?create or ?join=CODE');
  }

  /// [guests]: the `guests` parameter of a table room (KLD-088), 1–3.
  void _create(WebSocket ws, String client, String? guests) {
    final capacity = guests == null ? 1 : int.tryParse(guests);
    if (capacity == null || capacity < 1 || capacity > relayMaxGuests) {
      return _refuse(ws, 'bad request: guests must be 1 to $relayMaxGuests');
    }
    if (_rooms.length >= maxRooms) return _refuse(ws, 'too many rooms, try again later');
    if (maxRoomsPerAddress > 0 && _rooms.values.where((r) => r.owner == client).length >= maxRoomsPerAddress) {
      return _refuse(ws, 'too many rooms from this address, try again later');
    }
    String code;
    do {
      code = newRoomCode(_random);
    } while (_rooms.containsKey(code));
    final room = _rooms[code] = _Room(this, code, _newKey(), capacity, client);
    room.attachHost(ws);
  }

  String _newKey() => List.generate(16, (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();

  void _join(WebSocket ws, String client, String raw) {
    final code = normalizeRoomCode(raw);
    if (_joinBlocked(ws, client, code ?? raw)) return;
    final room = code == null ? null : _rooms[code];
    if (room == null) {
      joinStrikes.strike(client);
      return _refuse(ws, 'no room with code ${code ?? raw.trim().toUpperCase()}');
    }
    if (room.host == null) {
      return _refuse(ws, 'the host of room $code is away, try again in a moment', error: relayErrorHostAway);
    }
    if (room.full) return _refuse(ws, 'room $code is full');
    room.attachGuest(ws);
  }

  /// KLD-120: a host comes back to its room. A wrong key gets the same
  /// answer as an unknown code.
  void _resume(WebSocket ws, String client, String raw, String key) {
    final code = normalizeRoomCode(raw);
    if (_joinBlocked(ws, client, code ?? raw)) return;
    final room = code == null ? null : _rooms[code];
    if (room == null || !_sameKey(key, room.key)) {
      joinStrikes.strike(client);
      return _refuse(ws, 'no room with code ${code ?? raw.trim().toUpperCase()}');
    }
    room.attachHost(ws);
  }

  /// KLD-136: whether [client] named too many unknown rooms lately; then
  /// [ws] is refused, whatever the code. The message starts like the
  /// unknown-code answer, so clients that do not know `join-limit` show
  /// their "no such room" text.
  bool _joinBlocked(WebSocket ws, String client, String code) {
    if (!joinStrikes.blocked(client)) return false;
    _refuse(ws, 'no room with code ${code.trim().toUpperCase()}: too many unknown room codes from this address, '
        'try again in a few minutes', error: relayErrorJoinLimit);
    return true;
  }

  static bool _sameKey(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  void _refuse(WebSocket ws, String message, {String? error}) {
    ws.done.catchError((_) {});
    _send(ws, relayControl(relayError, {if (error != null) relayErrorField: error, 'message': message}));
    _close(ws, WebSocketStatus.policyViolation);
  }

  /// KLD-112: whether [raw] is a current club code; refuses [ws] if not.
  /// Missing, unknown, revoked and rate-limited codes are refused the same
  /// way for create and join, before any room is looked at.
  Future<bool> _clubAdmits(WebSocket ws, String address, String? raw) async {
    if (raw == null || raw.trim().isEmpty) {
      _refuse(ws, relayClubMissingText, error: relayErrorClubMissing);
      return false;
    }
    if (_strikes.blocked(address)) {
      _refuse(ws, 'too many wrong club codes, try again later', error: relayErrorClubWrong);
      return false;
    }
    if (await clubCodes!.check(raw) == null) {
      _strikes.strike(address);
      _refuse(ws, relayClubWrongText, error: relayErrorClubWrong);
      return false;
    }
    return true;
  }

  void _sweep() {
    _strikes.prune();
    joinStrikes.prune();
    for (final room in _rooms.values.toList()) {
      if (room.idle.elapsed > idleTimeout) {
        room.shutDown('room expired (idle)');
      } else if ((room.away?.elapsed ?? Duration.zero) > hostGrace) {
        room._log('the host did not come back within ${hostGrace.inSeconds} s');
        room.shutDown('host left');
      }
    }
  }

  // ---------------------------------------------------------------- static

  Future<void> _serveStatic(HttpRequest request) async {
    final response = request.response;
    if (request.method != 'GET' && request.method != 'HEAD') {
      response.headers.set(HttpHeaders.allowHeader, 'GET, HEAD');
      return _plain(request, HttpStatus.methodNotAllowed, 'Method not allowed.\n');
    }
    final file = await _resolve(request.uri);
    if (file == null) return _plain(request, HttpStatus.notFound, 'Not found.\n');
    final name = file.path.split(Platform.pathSeparator).last;
    response.headers
      ..contentType = ContentType.parse(mimeTypeFor(name))
      ..set('X-Content-Type-Options', 'nosniff')
      // index.html, the service worker and the manifest must be revalidated
      // so a new build is picked up; everything else may be cached briefly.
      ..set(HttpHeaders.cacheControlHeader, _revalidate(name) ? 'no-cache' : 'max-age=300');
    try {
      final length = await file.length();
      response.contentLength = length;
      if (request.method == 'HEAD') {
        await response.close();
      } else {
        await response.addStream(file.openRead());
        await response.close();
      }
    } catch (_) {
      try {
        await response.close();
      } catch (_) {}
    }
  }

  static bool _revalidate(String name) =>
      name.endsWith('.html') || name == 'flutter_service_worker.js' || name == 'sw.js' || name.endsWith('.webmanifest') ||
      name == 'manifest.json' || name == 'version.json';

  /// The file for [uri] inside [webRoot], or null. `/` and directories map
  /// to their `index.html`. Path segments `.`/`..`, encoded separators and
  /// symbolic links leading outside the root are refused.
  Future<File?> _resolve(Uri uri) async {
    final root = _webRootPath!;
    final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    for (final s in segments) {
      if (s == '.' || s == '..' || s.contains('/') || s.contains('\\') || s.contains('\u0000')) return null;
    }
    var path = [root, ...segments].join(Platform.pathSeparator);
    if (await FileSystemEntity.isDirectory(path)) path = '$path${Platform.pathSeparator}index.html';
    final file = File(path);
    if (!await file.exists()) return null;
    final String resolved;
    try {
      resolved = await file.resolveSymbolicLinks();
    } on FileSystemException {
      return null;
    }
    if (!resolved.startsWith('$root${Platform.pathSeparator}')) return null;
    return File(resolved);
  }

  static void _plain(HttpRequest request, int status, String body) {
    request.response
      ..statusCode = status
      ..headers.contentType = ContentType.text
      ..write(body);
    request.response.close().catchError((_) {});
  }

  // ----------------------------------------------------------- forwarding

  static void _send(WebSocket ws, String line) {
    try {
      if (ws.readyState == WebSocket.open) ws.add(line);
    } catch (_) {}
  }

  static void _close(WebSocket ws, [int code = WebSocketStatus.normalClosure]) {
    ws.close(code).timeout(const Duration(seconds: 2), onTimeout: () => null).catchError((_) => null);
  }
}

class _Room {
  final RelayServer server;
  final String code;

  /// The secret that lets the host come back (KLD-120), sent with `relay.room`.
  final String key;

  /// How many guests may be in the room at once: 1 for the classic room;
  /// 2–3 for a table room (KLD-088), whose guest lines travel wrapped
  /// (`relay.from` / `relay.to`, each guest named by its `peer` number).
  final int capacity;

  /// The host's connection; null while the host is away (KLD-120).
  WebSocket? host;

  /// The guests by peer number (at most [capacity]).
  final Map<int, WebSocket> guests = {};
  int _nextPeer = 1;
  final Stopwatch idle = Stopwatch()..start();

  /// Running while the host is away.
  Stopwatch? away;
  bool _closed = false;

  /// The address the room was opened from ([addressKey]), for
  /// [RelayServer.maxRoomsPerAddress]. Never logged.
  final String owner;

  _Room(this.server, this.code, this.key, this.capacity, this.owner);

  bool get table => capacity > 1;
  bool get full => guests.length >= capacity;

  void _log(String event) => server.log?.call('Room $code: $event');

  /// The host's connection: a new room, or the host coming back (KLD-120).
  /// A connection the host still had is replaced, and the guests are
  /// dropped: their sessions were with the host's old connection; they rejoin.
  void attachHost(WebSocket ws) {
    final old = host;
    final wasAway = away?.elapsed;
    if (wasAway != null) {
      _log('host back after ${wasAway.inSeconds} s');
    } else if (old != null) {
      _log('host back (its old connection is replaced)');
    } else {
      _log(table ? 'opened for $capacity guests' : 'opened');
    }
    host = ws;
    away = null;
    idle.reset();
    if (old != null) {
      RelayServer._send(old, relayControl(relayClosed, {'reason': 'replaced by a new host connection'}));
      RelayServer._close(old, WebSocketStatus.goingAway);
    }
    _dropGuests();
    ws.done.catchError((_) {});
    RelayServer._send(ws, relayControl(relayRoom, {'code': code, 'key': key, if (table) relayGuestsParam: capacity}));
    server._onOverflow(ws, () => _violation(ws, _tooLong));
    ws.listen((frame) => _fromHost(ws, frame),
        onDone: () => _hostGone(ws),
        // A frame over dart:io's limit (or a broken frame) is the host's
        // fault: like a too long line, it closes the room (KLD-136).
        onError: (Object e) => e is WebSocketException ? _violation(ws, _tooLong) : _hostGone(ws, failed: true));
  }

  void attachGuest(WebSocket ws) {
    final peer = _nextPeer++;
    guests[peer] = ws;
    _log(table ? 'guest $peer joined' : 'guest joined');
    ws.done.catchError((_) {});
    idle.reset();
    RelayServer._send(host!, table ? relayControl(relayPeer, {relayPeerField: peer}) : relayControl(relayPeer));
    server._onOverflow(ws, () => _violation(ws, _tooLong));
    ws.listen((frame) => _fromGuest(ws, peer, frame),
        onDone: () => _guestGone(ws, peer, 'guest disconnected'),
        onError: (_) => _guestGone(ws, peer, 'guest connection failed'));
  }

  /// The host's connection [ws] ended. A clean close (code 1000, or none)
  /// is the host leaving; anything else (no close frame, no answer to the
  /// relay's ping, "going away") makes it away for [RelayServer.hostGrace].
  void _hostGone(WebSocket ws, {bool failed = false}) {
    if (_closed || !identical(ws, host)) return;
    final code = ws.closeCode;
    final left = !failed && (code == WebSocketStatus.normalClosure || code == WebSocketStatus.noStatusReceived);
    final how = failed ? 'connection error' : 'close code $code';
    if (left || server.hostGrace <= Duration.zero) {
      _log(left ? 'host left ($how)' : 'host connection ended ($how), no grace period');
      return shutDown(failed ? 'host connection failed' : 'host left');
    }
    _log('host away ($how), the room waits ${server.hostGrace.inSeconds} s for it');
    host = null;
    away = Stopwatch()..start();
    _dropGuests();
  }

  /// Checks one frame against [limit] (default: the relay's line limit);
  /// returns the line to forward, or null after refusing.
  String? _check(WebSocket from, Object? frame, {int? limit}) {
    if (frame is! String) {
      _violation(from, 'binary frames are not relayed');
      return null;
    }
    if (frame.length > (limit ?? server.maxLineLength)) {
      _violation(from, _tooLong);
      return null;
    }
    return frame;
  }

  String get _tooLong => 'line too long (max ${server.maxLineLength} characters)';

  void _fromHost(WebSocket ws, Object? frame) {
    server._delivered(ws);
    if (_closed || !identical(ws, host)) return;
    // A table room's lines are wrapped: room for the escaping of `line`.
    final line = _check(ws, frame, limit: table ? 2 * server.maxLineLength + 1024 : null);
    if (line == null) return;
    idle.reset();
    final control = parseRelayControl(line);
    if (control == null) {
      // The classic room forwards the line; a table room needs `relay.to`.
      if (!table) guests.values.forEach((g) => RelayServer._send(g, line));
      return;
    }
    final peer = control[relayPeerField];
    switch (control['t']) {
      case relayKick when !table:
        _dropGuests();
      case relayKick when peer is int:
        _dropGuest(peer);
      case relayTo when table && peer is int:
        final inner = control['line'];
        if (inner is! String || inner.length > server.maxLineLength) {
          return _violation(ws, _tooLong);
        }
        final g = guests[peer];
        if (g != null) RelayServer._send(g, inner);
      default:
        break; // other control lines from the host are ignored
    }
  }

  void _fromGuest(WebSocket ws, int peer, Object? frame) {
    server._delivered(ws);
    if (_closed || !identical(ws, guests[peer])) return;
    final line = _check(ws, frame);
    if (line == null) return;
    if (parseRelayControl(line) != null) return _violation(ws, 'relay control messages are not allowed from a guest');
    idle.reset();
    final h = host;
    if (h == null) return;
    RelayServer._send(h, table ? relayControl(relayFrom, {relayPeerField: peer, 'line': line}) : line);
  }

  /// A rule broken by [ws]: `relay.error`, then close. The host breaking a
  /// rule closes the room; a guest only loses its own connection.
  void _violation(WebSocket ws, String message) {
    RelayServer._send(ws, relayControl(relayError, {'message': message}));
    if (identical(ws, host)) {
      shutDown('host broke the relay rules');
    } else {
      for (final MapEntry(key: peer, value: g) in guests.entries.toList()) {
        if (identical(g, ws)) _guestGone(ws, peer, message);
      }
      RelayServer._close(ws, WebSocketStatus.policyViolation);
    }
  }

  /// Drops guest [peer] without `relay.left`: the host asked for it
  /// (`relay.kick`).
  void _dropGuest(int peer) {
    final g = guests.remove(peer);
    if (g != null) RelayServer._close(g);
  }

  /// Drops every guest without `relay.left`: the host asked for it (a
  /// classic room's `relay.kick`), or the host's connection changed (KLD-120).
  void _dropGuests() {
    for (final peer in guests.keys.toList()) {
      _dropGuest(peer);
    }
  }

  void _guestGone(WebSocket ws, int peer, String reason) {
    if (_closed || !identical(ws, guests[peer])) return;
    guests.remove(peer);
    _log('guest${table ? ' $peer' : ''} gone ($reason, close code ${ws.closeCode})');
    final h = host;
    if (h != null) {
      RelayServer._send(
          h, relayControl(relayLeft, {if (table) relayPeerField: peer, 'reason': reason}));
    }
  }

  /// Closes the room: the guests and (if still there) the host get
  /// `relay.closed {reason}`, then every connection is closed.
  void shutDown(String reason) {
    if (_closed) return;
    _closed = true;
    _log('closed: $reason');
    server._rooms.remove(code);
    for (final ws in [host, ...guests.values]) {
      if (ws == null) continue;
      RelayServer._send(ws, relayControl(relayClosed, {'reason': reason}));
      RelayServer._close(ws, WebSocketStatus.goingAway);
    }
    host = null;
    guests.clear();
  }
}

/// The Content-Type for a file name (by extension), for serving a Flutter
/// web build: `.wasm`, `.mjs`, `.webmanifest` included. Unknown extensions
/// are `application/octet-stream`.
String mimeTypeFor(String fileName) {
  final dot = fileName.lastIndexOf('.');
  final ext = dot < 0 ? '' : fileName.substring(dot + 1).toLowerCase();
  return switch (ext) {
    'html' || 'htm' => 'text/html; charset=utf-8',
    'js' || 'mjs' => 'text/javascript; charset=utf-8',
    'json' || 'map' => 'application/json; charset=utf-8',
    'webmanifest' => 'application/manifest+json; charset=utf-8',
    'wasm' => 'application/wasm',
    'css' => 'text/css; charset=utf-8',
    'txt' => 'text/plain; charset=utf-8',
    'svg' => 'image/svg+xml',
    'png' => 'image/png',
    'jpg' || 'jpeg' => 'image/jpeg',
    'gif' => 'image/gif',
    'webp' => 'image/webp',
    'ico' => 'image/x-icon',
    'ttf' => 'font/ttf',
    'otf' => 'font/otf',
    'woff' => 'font/woff',
    'woff2' => 'font/woff2',
    'mp3' => 'audio/mpeg',
    'wav' => 'audio/wav',
    'xml' => 'application/xml',
    _ => 'application/octet-stream',
  };
}

/// Binds [address], or by default every interface dual-stack (IPv6 `::`
/// with `v6Only: false`, which accepts IPv4 too); IPv4 `0.0.0.0` where
/// IPv6 is not available. (The socket the HTTP server listens on, so the
/// relay can meter its connections, KLD-136.)
Future<ServerSocket> _bind(Object? address, int port) async {
  if (address != null) return ServerSocket.bind(address, port);
  try {
    return await ServerSocket.bind(InternetAddress.anyIPv6, port, v6Only: false);
  } on SocketException {
    return ServerSocket.bind(InternetAddress.anyIPv4, port);
  }
}
