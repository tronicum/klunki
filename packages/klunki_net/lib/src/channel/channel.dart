import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

/// A bidirectional stream of protocol messages, one JSON object (as text) per
/// message, independent of the wire:
///
/// - TCP: NDJSON, one message per `\n`-terminated line (`SocketChannel`).
/// - WebSocket: one message per text frame (`dart:io` `WebSocket` on the VM
///   and the host, the browser `WebSocket` on the web).
///
/// `Connection` runs the protocol (envelope checks, keepalive, `bye`/`error`,
/// timeout) on top of any channel, so host and guest logic exist once.
abstract class MessageChannel {
  /// Incoming messages; single subscription. Errors: [MalformedInput] for
  /// input that cannot be a message (invalid UTF-8, a binary frame); anything
  /// else is a transport failure. The stream ends when the peer closes.
  Stream<String> get messages;

  /// Queues [message] for sending. May throw if the channel is broken.
  void send(String message);

  /// Flushes queued messages (best effort), then closes the channel.
  /// Never throws.
  Future<void> close();

  /// Short transport name for logs and tests: `tcp` or `ws`.
  String get kind;
}

/// WebSocket close code of a client that drops its connection without
/// leaving (KLD-120): a relay keeps a host's room for it. Browsers may only
/// send 1000 or 3000–4999, so it is an application code.
const int closeCodeAway = 4000;

/// A channel that can also be closed without "leaving" ([closeCodeAway]):
/// the WebSocket channels.
abstract class AbandonableChannel implements MessageChannel {
  /// Closes the channel with [closeCodeAway]. Never throws.
  Future<void> abandon();
}

/// Input on the wire that is not a protocol message at all; the receiver
/// answers with `error "malformed input (<what>)"`.
class MalformedInput implements Exception {
  final String what;
  const MalformedInput(this.what);
  @override
  String toString() => 'MalformedInput: $what';
}

/// Longest protocol message a receiver accepts, in UTF-16 code units (≈
/// bytes for the ASCII JSON of the protocol; KLD-136): the relay's default
/// line limit, the cap on a TCP line and on a WebSocket text frame of the
/// host's own listener. Longer input is [MalformedInput].
const int maxMessageLength = 256 * 1024;

/// [maxMessageLength] in UTF-8 bytes: a code unit takes at most 3.
const int maxMessageBytes = 3 * maxMessageLength;

/// Splits NDJSON bytes into lines like `utf8.decoder` + `LineSplitter`
/// (`\n`, an optional `\r` before it is dropped), but never holds more than
/// [maxBytes] of an unfinished line (KLD-136): a longer line becomes a
/// [MalformedInput] error and its bytes are dropped up to the next `\n`.
/// Invalid UTF-8 is a [MalformedInput] too.
class LineCap extends StreamTransformerBase<Uint8List, String> {
  final int maxBytes;
  final int maxLength;
  const LineCap({this.maxBytes = maxMessageBytes, this.maxLength = maxMessageLength});

  @override
  Stream<String> bind(Stream<Uint8List> stream) {
    final buffer = <int>[];
    var skipping = false; // inside a line that was too long
    void emit(EventSink<String> sink) {
      var end = buffer.length;
      if (end > 0 && buffer[end - 1] == 0x0D) end--;
      final String line;
      try {
        line = utf8.decode(buffer.sublist(0, end));
      } on FormatException {
        buffer.clear();
        return sink.addError(const MalformedInput('not UTF-8'));
      }
      buffer.clear();
      if (line.length > maxLength) return sink.addError(const MalformedInput('line too long'));
      sink.add(line);
    }

    return stream.transform(StreamTransformer<Uint8List, String>.fromHandlers(
      handleData: (chunk, sink) {
        var start = 0;
        while (start < chunk.length) {
          final nl = chunk.indexOf(0x0A, start);
          final end = nl < 0 ? chunk.length : nl;
          if (!skipping) {
            if (buffer.length + (end - start) > maxBytes) {
              buffer.clear();
              skipping = true;
              sink.addError(const MalformedInput('line too long'));
            } else {
              buffer.addAll(chunk.getRange(start, end));
            }
          }
          if (nl < 0) break;
          if (skipping) {
            skipping = false;
          } else {
            emit(sink);
          }
          start = nl + 1;
        }
      },
      handleDone: (sink) {
        if (!skipping && buffer.isNotEmpty) emit(sink);
        sink.close();
      },
    ));
  }
}
