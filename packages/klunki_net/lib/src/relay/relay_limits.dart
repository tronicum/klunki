import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Resource limits of the relay (KLD-136): which address a client counts
/// as, which proxies may name it, and a byte meter on every connection.

/// The key the per-address limits count [address] under: an IPv4 address
/// as it is (also when it arrives IPv4-mapped, `::ffff:1.2.3.4`, on the
/// dual-stack socket), an IPv6 address by its /64 prefix, the smallest
/// block a provider hands out (one home, one phone), so one client cannot
/// get a fresh count from every address of its block.
String addressKey(InternetAddress address) {
  final raw = address.rawAddress;
  if (raw.length == 4) return address.address;
  if (raw.length == 16) {
    final mapped = raw.sublist(0, 10).every((b) => b == 0) && raw[10] == 0xff && raw[11] == 0xff;
    if (mapped) return raw.sublist(12).join('.');
    final groups = [for (var i = 0; i < 8; i += 2) ((raw[i] << 8) | raw[i + 1]).toRadixString(16)];
    return '${groups.join(':')}::/64';
  }
  return address.address; // a Unix socket path
}

/// The reverse proxies (addresses or CIDR blocks, `--trust-proxy`) whose
/// `X-Forwarded-For` header the relay believes. Without them the relay
/// counts every client under the address of the connection: behind a proxy
/// that is the proxy's, and all clients share one count.
class TrustedProxies {
  final List<(Uint8List, int)> _blocks;

  TrustedProxies._(this._blocks);

  /// Parses `ADDR[/BITS]` entries (IPv4 or IPv6); throws [FormatException]
  /// for anything else.
  factory TrustedProxies.parse(Iterable<String> entries) {
    final blocks = <(Uint8List, int)>[];
    for (final raw in entries) {
      final entry = raw.trim();
      if (entry.isEmpty) continue;
      final slash = entry.indexOf('/');
      final ip = InternetAddress.tryParse(slash < 0 ? entry : entry.substring(0, slash));
      if (ip == null) throw FormatException('not an IP address or CIDR block', entry);
      final bytes = _normal(ip.rawAddress);
      final max = bytes.length * 8;
      final bits = slash < 0 ? max : int.tryParse(entry.substring(slash + 1));
      if (bits == null || bits < 0 || bits > max) throw FormatException('bad prefix length', entry);
      blocks.add((bytes, bits));
    }
    return TrustedProxies._(blocks);
  }

  bool get isEmpty => _blocks.isEmpty;

  /// Whether [address] is one of the trusted proxies.
  bool contains(InternetAddress address) {
    final bytes = _normal(address.rawAddress);
    for (final (block, bits) in _blocks) {
      if (block.length != bytes.length) continue;
      if (_prefixMatches(block, bytes, bits)) return true;
    }
    return false;
  }

  /// The client's address for a connection from [peer] carrying the
  /// `X-Forwarded-For` values [forwardedFor]: [peer] itself unless it is a
  /// trusted proxy; then the right-most forwarded address that is not a
  /// trusted proxy (a proxy appends the address it saw, so entries to the
  /// left of it may be made up by the client). A trusted proxy that sent no
  /// usable header counts as itself.
  InternetAddress clientOf(InternetAddress peer, List<String>? forwardedFor) {
    if (!contains(peer) || forwardedFor == null) return peer;
    final hops = [for (final h in forwardedFor) ...h.split(',')].map((s) => s.trim()).toList();
    for (final hop in hops.reversed) {
      final ip = InternetAddress.tryParse(hop);
      if (ip == null) return peer; // garbage from a proxy we trust: do not guess
      if (!contains(ip)) return ip;
    }
    return peer;
  }

  static Uint8List _normal(Uint8List raw) {
    final mapped = raw.length == 16 && raw.sublist(0, 10).every((b) => b == 0) && raw[10] == 0xff && raw[11] == 0xff;
    return mapped ? Uint8List.fromList(raw.sublist(12)) : raw;
  }

  static bool _prefixMatches(Uint8List a, Uint8List b, int bits) {
    final whole = bits ~/ 8;
    for (var i = 0; i < whole; i++) {
      if (a[i] != b[i]) return false;
    }
    final rest = bits % 8;
    if (rest == 0) return true;
    final mask = (0xff << (8 - rest)) & 0xff;
    return (a[whole] & mask) == (b[whole] & mask);
  }
}

/// Counts the bytes one connection received since its last complete
/// message. dart:io's WebSocket collects the fragments of a message without
/// a bound (its `maxPayloadLength` limits one frame, not a message sent in
/// many small frames), so the relay counts below it, on the socket: past
/// [limit] (null: no limit, plain HTTP) the connection is cut before
/// dart:io buffers more.
class ByteMeter {
  /// Most bytes between two delivered messages; null: unlimited.
  int? limit;

  /// Called once when [limit] is exceeded, before the socket is destroyed.
  void Function()? onOver;

  int _count = 0;
  bool _over = false;

  /// A complete message arrived: start counting again.
  void delivered() => _count = 0;

  /// Whether the connection was cut for exceeding [limit].
  bool get over => _over;

  bool _add(int n) {
    if (_over) return false;
    _count += n;
    final l = limit;
    if (l == null || _count <= l) return true;
    _over = true;
    try {
      onOver?.call();
    } catch (_) {}
    return false;
  }
}

/// A listening socket whose connections are metered ([ByteMeter]); give
/// it to `HttpServer.listenOn`. [meterOf] finds the meter of a request's
/// connection by its remote address and port.
class MeteredServerSocket extends StreamView<Socket> implements ServerSocket {
  final ServerSocket _inner;
  final Map<String, ByteMeter> _meters;

  MeteredServerSocket._(this._inner, this._meters)
      : super(_inner.map((s) => _MeteredSocket(s, _meters)));

  factory MeteredServerSocket(ServerSocket inner) => MeteredServerSocket._(inner, {});

  /// The meter of the connection [info] describes, or null if it is gone.
  ByteMeter? meterOf(HttpConnectionInfo? info) =>
      info == null ? null : _meters[_key(info.remoteAddress, info.remotePort)];

  /// Open connections (for tests).
  int get connections => _meters.length;

  static String _key(InternetAddress address, int port) => '${address.address}|$port';

  @override
  InternetAddress get address => _inner.address;

  @override
  int get port => _inner.port;

  @override
  Future<ServerSocket> close() async {
    await _inner.close();
    return this;
  }
}

class _MeteredSocket extends StreamView<Uint8List> implements Socket {
  /// Bytes counted at a time; the meter may run this far behind.
  static const _slice = 4096;

  final Socket _s;

  factory _MeteredSocket(Socket s, Map<String, ByteMeter> meters) {
    final meter = ByteMeter();
    final key = MeteredServerSocket._key(s.remoteAddress, s.remotePort);
    meters[key] = meter;
    void forget() {
      if (identical(meters[key], meter)) meters.remove(key);
    }

    s.done.then((_) => forget(), onError: (_) => forget());
    final stream = s.transform(StreamTransformer<Uint8List, Uint8List>.fromHandlers(
      handleData: (chunk, sink) {
        // In slices: dart:io parses each slice at once (synchronously) and
        // a message it completes resets the meter before the next slice is
        // counted, so a read holding many small messages is not mistaken
        // for one long message.
        for (var start = 0; start < chunk.length; start += _slice) {
          final end = start + _slice < chunk.length ? start + _slice : chunk.length;
          if (!meter._add(end - start)) {
            // Past the limit: drop the bytes and cut the connection.
            forget();
            s.destroy();
            return;
          }
          sink.add(start == 0 && end == chunk.length ? chunk : Uint8List.sublistView(chunk, start, end));
        }
      },
      handleDone: (sink) {
        forget();
        sink.close();
      },
    ));
    return _MeteredSocket._(s, stream, forget);
  }

  final void Function() _forget;

  _MeteredSocket._(this._s, Stream<Uint8List> stream, this._forget) : super(stream);

  @override
  Encoding get encoding => _s.encoding;
  @override
  set encoding(Encoding value) => _s.encoding = value;
  @override
  void add(List<int> data) => _s.add(data);
  @override
  void addError(Object error, [StackTrace? stackTrace]) => _s.addError(error, stackTrace);
  @override
  Future addStream(Stream<List<int>> stream) => _s.addStream(stream);
  @override
  Future close() => _s.close();
  @override
  Future get done => _s.done;
  @override
  Future flush() => _s.flush();
  @override
  void write(Object? object) => _s.write(object);
  @override
  void writeAll(Iterable objects, [String separator = '']) => _s.writeAll(objects, separator);
  @override
  void writeCharCode(int charCode) => _s.writeCharCode(charCode);
  @override
  void writeln([Object? object = '']) => _s.writeln(object);
  @override
  InternetAddress get address => _s.address;
  @override
  int get port => _s.port;
  @override
  InternetAddress get remoteAddress => _s.remoteAddress;
  @override
  int get remotePort => _s.remotePort;
  @override
  bool setOption(SocketOption option, bool enabled) => _s.setOption(option, enabled);
  @override
  Uint8List getRawOption(RawSocketOption option) => _s.getRawOption(option);
  @override
  void setRawOption(RawSocketOption option) => _s.setRawOption(option);
  @override
  void destroy() {
    _forget();
    _s.destroy();
  }
}
