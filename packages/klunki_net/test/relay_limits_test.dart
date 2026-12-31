// KLD-136: resource limits of the relay and of the TCP channel: bytes per
// message on the wire (also a message split into many WebSocket frames),
// open rooms per address, unknown room codes per address, X-Forwarded-For
// only from trusted proxies, the TCP line cap.
@Timeout(Duration(seconds: 60))
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:klunki_net/relay_server.dart';
import 'package:klunki_net/src/channel/channel.dart';
import 'package:klunki_net/src/channel/socket_channel.dart';
import 'package:klunki_net/src/cli/cli.dart';
import 'package:test/test.dart';

import 'support.dart';

/// A WebSocket client of the relay; [headers] e.g. `X-Forwarded-For`.
class Peer {
  final WebSocket ws;
  final List<String> lines = [];
  bool closed = false;
  int _cursor = 0;

  Peer(this.ws) {
    ws.listen((f) => lines.add(f as String), onError: (_) => closed = true, onDone: () => closed = true);
  }

  static Future<Peer> connect(RelayServer relay, String query, {Map<String, String>? headers}) async =>
      Peer(await WebSocket.connect('ws://127.0.0.1:${relay.port}/relay?$query', headers: headers));

  Future<Map<String, dynamic>> nextJson() async {
    await until(() => _cursor < lines.length);
    return jsonDecode(lines[_cursor++]) as Map<String, dynamic>;
  }

  Future<String> next() async {
    await until(() => _cursor < lines.length);
    return lines[_cursor++];
  }
}

/// A WebSocket client written by hand, so it can send a message in many
/// fragments (dart:io's own client never does).
class RawWs {
  final Socket socket;
  final List<int> received = [];
  bool closed = false;
  final _random = Random(7);

  RawWs._(this.socket);

  static Future<RawWs> connect(RelayServer relay, String query) async {
    final socket = await Socket.connect(loopback, relay.port);
    final raw = RawWs._(socket);
    unawaited(socket.done.then((_) {}, onError: (_) => raw.closed = true));
    socket.listen(raw.received.addAll, onError: (_) => raw.closed = true, onDone: () => raw.closed = true);
    socket.write('GET /relay?$query HTTP/1.1\r\n'
        'Host: 127.0.0.1:${relay.port}\r\n'
        'Upgrade: websocket\r\n'
        'Connection: Upgrade\r\n'
        'Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==\r\n'
        'Sec-WebSocket-Version: 13\r\n\r\n');
    await until(() => latin1.decode(raw.received, allowInvalid: true).contains('\r\n\r\n'));
    expect(latin1.decode(raw.received, allowInvalid: true), startsWith('HTTP/1.1 101'));
    return raw;
  }

  /// One frame (masked, as a client must): [opcode] 1 = text, 0 = continuation.
  void frame(int opcode, List<int> payload, {required bool fin}) {
    final header = BytesBuilder()..addByte((fin ? 0x80 : 0) | opcode);
    final n = payload.length;
    if (n < 126) {
      header.addByte(0x80 | n);
    } else if (n < 65536) {
      header
        ..addByte(0x80 | 126)
        ..add([n >> 8, n & 0xff]);
    } else {
      header.addByte(0x80 | 127);
      for (var i = 7; i >= 0; i--) {
        header.addByte((n >> (8 * i)) & 0xff);
      }
    }
    final mask = List.generate(4, (_) => _random.nextInt(256));
    header.add(mask);
    final body = Uint8List(n);
    for (var i = 0; i < n; i++) {
      body[i] = payload[i] ^ mask[i & 3];
    }
    if (closed) return;
    try {
      socket
        ..add(header.takeBytes())
        ..add(body);
    } on SocketException {
      closed = true; // the relay cut the connection
    }
  }

  /// A text message in fragments of [size] bytes.
  void fragmented(String text, int size) {
    final bytes = utf8.encode(text);
    for (var start = 0; start < bytes.length; start += size) {
      final end = min(start + size, bytes.length);
      frame(start == 0 ? 1 : 0, bytes.sublist(start, end), fin: end == bytes.length);
    }
  }
}

void main() {
  group('relay: bytes per message on the wire', () {
    late RelayServer relay;
    tearDown(() => relay.close());

    test('a message in fragments arrives whole; many messages pass the meter', () async {
      relay = await RelayServer.start(port: 0, address: loopback, maxLineLength: 100);
      final host = await Peer.connect(relay, 'create');
      final code = (await host.nextJson())['code'] as String;
      final guest = await RawWs.connect(relay, 'join=$code');
      expect(await host.nextJson(), {'t': 'relay.peer'});
      guest.fragmented('{"type":"hello","name":"Bea"}', 4);
      expect(await host.next(), '{"type":"hello","name":"Bea"}');
      // 1500 lines of 100 characters: far more than the meter allows
      // between two messages, but each message resets it.
      for (var i = 0; i < 1500; i++) {
        guest.frame(1, utf8.encode('$i'.padLeft(100, 'x')), fin: true);
      }
      for (var i = 0; i < 1500; i++) {
        expect(await host.next(), '$i'.padLeft(100, 'x'));
      }
      expect(guest.closed, isFalse);
    });

    test('a guest that never finishes its message is cut off before the relay buffers it', () async {
      relay = await RelayServer.start(port: 0, address: loopback, maxLineLength: 100);
      final host = await Peer.connect(relay, 'create');
      final code = (await host.nextJson())['code'] as String;
      final guest = await RawWs.connect(relay, 'join=$code');
      expect(await host.nextJson(), {'t': 'relay.peer'});
      // Fragments of 1000 bytes, each far below dart:io's frame limit,
      // never finished: 300 KB, much more than one message may be.
      guest.frame(1, List.filled(1000, 0x78), fin: false);
      for (var i = 0; i < 300 && !guest.closed; i++) {
        guest.frame(0, List.filled(1000, 0x78), fin: false);
        if (i % 20 == 0) await Future<void>.delayed(Duration.zero);
      }
      await until(() => guest.closed);
      final left = await host.nextJson();
      expect(left['t'], 'relay.left');
      expect(left['reason'], 'line too long (max 100 characters)');
      expect(relay.roomCount, 1, reason: 'a guest breaking the rule only loses its own connection');
    });

    test('a host that never finishes its message closes its room', () async {
      relay = await RelayServer.start(port: 0, address: loopback, maxLineLength: 100);
      final host = await RawWs.connect(relay, 'create');
      await until(() => relay.roomCount == 1);
      host.frame(1, List.filled(1000, 0x79), fin: false);
      for (var i = 0; i < 300 && !host.closed; i++) {
        host.frame(0, List.filled(1000, 0x79), fin: false);
        if (i % 20 == 0) await Future<void>.delayed(Duration.zero);
      }
      await until(() => host.closed && relay.roomCount == 0);
    });

    test('one frame over the limit is refused by its header', () async {
      relay = await RelayServer.start(port: 0, address: loopback, maxLineLength: 100);
      final host = await Peer.connect(relay, 'create');
      final code = (await host.nextJson())['code'] as String;
      final guest = await RawWs.connect(relay, 'join=$code');
      expect(await host.nextJson(), {'t': 'relay.peer'});
      // Announces 1 GB and sends only the header and a few bytes.
      guest.socket.add([0x81, 0x80 | 127, 0, 0, 0, 0, 0x40, 0, 0, 0, 1, 2, 3, 4, 0x78, 0x78]);
      await until(() => guest.closed);
      expect((await host.nextJson())['t'], 'relay.left');
    });
  });

  group('relay: per-address limits', () {
    late RelayServer relay;
    tearDown(() => relay.close());

    test('rooms per address: the third room of one address is refused', () async {
      relay = await RelayServer.start(port: 0, address: loopback, maxRoomsPerAddress: 2);
      final a = await Peer.connect(relay, 'create');
      expect((await a.nextJson())['t'], 'relay.room');
      final b = await Peer.connect(relay, 'create');
      expect((await b.nextJson())['t'], 'relay.room');
      // Without a trusted proxy the header changes nothing.
      final c = await Peer.connect(relay, 'create', headers: {'X-Forwarded-For': '203.0.113.9'});
      expect(await c.nextJson(),
          {'t': 'relay.error', 'message': 'too many rooms from this address, try again later'});
      await until(() => c.closed);
      expect(relay.roomCount, 2);
      await a.ws.close();
      await until(() => relay.roomCount == 1);
      final d = await Peer.connect(relay, 'create');
      expect((await d.nextJson())['t'], 'relay.room', reason: 'a closed room frees its place');
    });

    test('behind a trusted proxy each forwarded address has its own count', () async {
      relay = await RelayServer.start(
          port: 0,
          address: loopback,
          maxRoomsPerAddress: 1,
          trustedProxies: TrustedProxies.parse(['127.0.0.0/8']));
      Future<Map<String, dynamic>> create(String forwarded) async =>
          (await Peer.connect(relay, 'create', headers: {'X-Forwarded-For': forwarded})).nextJson();
      expect((await create('203.0.113.5'))['t'], 'relay.room');
      expect((await create('203.0.113.6'))['t'], 'relay.room');
      // A client cannot pick its address: the proxy appends the real one.
      expect((await create('198.51.100.1, 203.0.113.5'))['message'],
          'too many rooms from this address, try again later');
      expect(relay.roomCount, 2);
    });

    test('unknown room codes: after the limit even a valid code is refused, with join-limit', () async {
      relay = await RelayServer.start(
          port: 0,
          address: loopback,
          joinStrikes: ClubStrikes(limit: 3),
          trustedProxies: TrustedProxies.parse(['127.0.0.1']));
      final host = await Peer.connect(relay, 'create');
      final code = (await host.nextJson())['code'] as String;
      final probe = {'X-Forwarded-For': '203.0.113.7'};
      for (final wrong in ['22222', '33333', '44444']) {
        final g = await Peer.connect(relay, 'join=$wrong', headers: probe);
        expect(await g.nextJson(), {'t': 'relay.error', 'message': 'no room with code $wrong'});
      }
      final blocked = await Peer.connect(relay, 'join=$code', headers: probe);
      final refusal = await blocked.nextJson();
      expect(refusal['error'], relayErrorJoinLimit);
      expect(refusal['message'], startsWith('no room with code $code'),
          reason: 'older clients classify it as an unknown code');
      await until(() => blocked.closed);
      final resume = await Peer.connect(relay, 'resume=$code&key=00', headers: probe);
      expect((await resume.nextJson())['error'], relayErrorJoinLimit);
      // Another address is not affected; the host did not see the probes.
      final guest = await Peer.connect(relay, 'join=$code', headers: {'X-Forwarded-For': '203.0.113.8'});
      expect(await host.nextJson(), {'t': 'relay.peer'});
      expect(guest.closed, isFalse);
    });
  });

  group('addresses', () {
    test('addressKey: IPv4 as it is, IPv4-mapped as IPv4, IPv6 by its /64', () {
      expect(addressKey(InternetAddress('192.0.2.7')), '192.0.2.7');
      expect(addressKey(InternetAddress('::ffff:192.0.2.7')), '192.0.2.7');
      expect(addressKey(InternetAddress('2001:db8:1:2:aaaa::1')), '2001:db8:1:2::/64');
      expect(addressKey(InternetAddress('2001:db8:1:2:bbbb::9')), addressKey(InternetAddress('2001:db8:1:2::1')));
      expect(addressKey(InternetAddress('2001:db8:1:3::1')), isNot(addressKey(InternetAddress('2001:db8:1:2::1'))));
    });

    test('TrustedProxies: blocks, mapped addresses, right-most untrusted hop', () {
      final p = TrustedProxies.parse(['10.0.0.0/8', '172.16.0.0/12', 'fd00::/8']);
      expect(p.contains(InternetAddress('10.1.2.3')), isTrue);
      expect(p.contains(InternetAddress('::ffff:172.20.0.2')), isTrue);
      expect(p.contains(InternetAddress('172.32.0.1')), isFalse);
      expect(p.contains(InternetAddress('fd12::1')), isTrue);
      final proxy = InternetAddress('172.20.0.2');
      expect(p.clientOf(proxy, ['198.51.100.1, 203.0.113.5']).address, '203.0.113.5');
      expect(p.clientOf(proxy, ['203.0.113.5, 10.0.0.9']).address, '203.0.113.5');
      expect(p.clientOf(proxy, null), proxy);
      expect(p.clientOf(proxy, ['garbage']), proxy);
      final outsider = InternetAddress('198.51.100.2');
      expect(p.clientOf(outsider, ['203.0.113.5']), outsider, reason: 'only a trusted proxy may name the client');
      expect(() => TrustedProxies.parse(['10.0.0.0/33']), throwsFormatException);
      expect(() => TrustedProxies.parse(['caddy']), throwsFormatException);
    });
  });

  group('TCP line cap', () {
    Future<List<Object>> feed(List<List<int>> chunks, {int maxBytes = 10}) async {
      final out = <Object>[];
      final done = Completer<void>();
      Stream.fromIterable(chunks.map(Uint8List.fromList))
          .transform(LineCap(maxBytes: maxBytes, maxLength: maxBytes))
          .listen(out.add, onError: (Object e) => out.add((e as MalformedInput).what), onDone: done.complete);
      await done.future;
      return out;
    }

    test('splits like LineSplitter, also UTF-8 split across chunks; caps long lines', () async {
      expect(await feed([utf8.encode('ab\r\ncd\nef')]), ['ab', 'cd', 'ef']);
      final ue = utf8.encode('ü\n'); // 2 bytes + newline
      expect(await feed([ue.sublist(0, 1), ue.sublist(1)]), ['ü']);
      expect(await feed([utf8.encode('0123456789\n')]), ['0123456789']);
      expect(await feed([utf8.encode('01234'), utf8.encode('567890'), utf8.encode('xyz\nok\n')]),
          ['line too long', 'ok'],
          reason: 'the rest of the long line is dropped, the next line is read');
      expect(await feed([[0xff, 0x0a], utf8.encode('ok\n')]), ['not UTF-8', 'ok']);
    });

    test('a TCP peer sending a line without end gets malformed input, not our memory', () async {
      final server = await ServerSocket.bind(loopback, 0);
      addTearDown(server.close);
      final accepted = server.first;
      final client = await Socket.connect(loopback, server.port);
      addTearDown(client.destroy);
      final channel = SocketChannel(await accepted);
      final error = Completer<Object>();
      channel.messages.listen((_) {}, onError: (Object e) => error.isCompleted ? null : error.complete(e));
      final chunk = Uint8List(64 * 1024)..fillRange(0, 64 * 1024, 0x78);
      for (var i = 0; i * chunk.length <= maxMessageBytes; i++) {
        client.add(chunk);
      }
      final e = await error.future.timeout(const Duration(seconds: 10));
      expect(e, isA<MalformedInput>().having((m) => m.what, 'what', 'line too long'));
      await channel.close();
    });
  });

  test('CLI: --max-rooms-per-address and --trust-proxy', () async {
    final stop = Completer<void>();
    final out = StringBuffer();
    final exit = runCli(['relay', '--port', '0', '--max-rooms-per-address', '1', '--trust-proxy', '127.0.0.1,::1'],
        out: out, bindAddress: InternetAddress.loopbackIPv4, relayStop: stop.future);
    await until(() => out.toString().contains('Press Ctrl+C to stop.'));
    expect(out.toString(), contains('Limits: 1 open rooms per address'));
    expect(out.toString(), contains('Trusting X-Forwarded-For'));
    stop.complete();
    expect(await exit, 0);
    expect(await runCli(['relay', '--trust-proxy', 'caddy'], err: StringBuffer()), usageExit);
    expect(await runCli(['relay', '--max-rooms-per-address', '-1'], err: StringBuffer()), usageExit);
  });
}
