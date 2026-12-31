# KLD-136: Relay resource limits

- **ID:** `KLD-136`
- **Title:** Bound what one client can take from the relay: bytes per message, rooms and unknown codes per address, TCP line length
- **Milestone:** Backlog (relay hardening, see KLD-114)
- **Status:** DONE
- **Depends on:** KLD-133 (one error-catching request handler), KLD-112 (`ClubStrikes`), KLD-120
- **Touched paths:**
  - `packages/klunki_net/lib/src/relay/{relay_server,relay_limits,relay_protocol,club_codes}.dart`, `lib/relay_server.dart`
  - `packages/klunki_net/lib/src/channel/{channel,socket_channel,io_websocket_channel,platform_io}.dart`
  - `packages/klunki_net/lib/src/cli/cli.dart`, `packages/klunki_net/PROTOCOL.md`
  - `packages/klunki_net/test/relay_limits_test.dart`
  - `deploy/cloudflare/{src,test}/**`, `deploy/cloudflare/README.md`, `deploy/docker/{compose.yaml,README.md}`

## Goal
Picks up the gaps KLD-133 left for a later card (same review). One client must not be able to make the relay
buffer without bound, open all 500 rooms, or guess room codes at full speed; a TCP peer must not make a host
buffer an endless line.

## What was found (verified in the code first)
1. **WebSocket message size.** `maxLineLength` was checked in `_check` on the finished `String`, after dart:io
   had collected the whole message. dart:io 3.13 has `WebSocketTransformer.upgrade(maxPayloadLength:)`, but it
   bounds **one frame** (and the inflated size of a compressed message): a message sent as many small
   continuation frames is still collected without bound (`_WebSocketProtocolTransformer._payload`).
2. **Rooms per client:** none; one client could open all `maxRooms` (500).
3. **Joins:** no limit; room codes are 5 of 31 symbols, and the first `hello` takes the guest seat.
4. **TCP:** `SocketChannel` used `utf8.decoder` + `LineSplitter`, no cap; only the 10 s hello deadline limited
   a line without `\n` (and after the hello nothing did).

## Done
- **Frames:** the relay upgrades with `maxPayloadLength = 3 · (2 · maxLineLength + 1024)` bytes (a table host's
  longest wrapped line in UTF-8), so a long frame fails on its header. **Messages in fragments:** the relay now
  listens on its own `ServerSocket` wrapped in `MeteredServerSocket` (`HttpServer.listenOn`): every connection
  counts the bytes received since its last complete message (`ByteMeter`, reset when dart:io delivers a
  message; fed in 4 KiB slices because dart:io parses synchronously). Past one frame limit + 64 KiB the
  connection is cut before dart:io buffers more; a guest loses its connection (`relay.left "line too long …"`),
  a host closes its room. A `WebSocketException` from the host (frame over the limit, broken frame) also
  closes the room instead of making the host "away". Real bound, no dependency.
- **Rooms per address:** `RelayServer.start(maxRoomsPerAddress: 20)`, `klunki relay --max-rooms-per-address N`
  (0 = off): `relay.error "too many rooms from this address, try again later"`.
- **Unknown room codes per address:** `joinStrikes` (a `ClubStrikes`, default 20 per 10 minutes): joins and
  host resumes naming no open room count; after that every join/resume from the address is refused, valid code
  or not, with `relay.error {error: "join-limit", message: "no room with code CODE: too many unknown room codes
  from this address, try again in a few minutes"}`. The message starts like the unknown-code answer, so every
  existing client (app `classifyRelayError`, CLI) shows its "no such room" text. No new wire format,
  `protocolVersion` unchanged; `join-limit` documented in PROTOCOL.md.
- **Addresses:** IPv4 as is, IPv4-mapped as IPv4, IPv6 by /64 (`addressKey`), for these limits and the club
  strikes. `X-Forwarded-For` is ignored by default; `--trust-proxy ADDR[/BITS],…` (`TrustedProxies`) makes the
  relay take the right-most forwarded address that is not a trusted proxy. `deploy/docker/compose.yaml` passes
  it for the private ranges (only Caddy reaches the relay there); the image's default `CMD` does not.
- **TCP:** `LineCap` replaces `utf8.decoder` + `LineSplitter`: at most `maxMessageBytes` (768 KiB = 3 ×
  `maxMessageLength`, the relay's 256 Ki character limit) of an unfinished line is held; longer is
  `MalformedInput('line too long')` → `error "malformed input (line too long)"`. The host's own WebSocket port
  upgrades with `maxPayloadLength: maxMessageBytes` and refuses longer text frames.
- **Cloudflare Worker:** same join limit (per isolate, like its wrong-code limit; IPv6 by /64), with tests.
  Message size: Cloudflare limits WebSocket messages itself (1 MiB), so nothing to add. Rooms per address: not
  done, it would need a global counter object (noted in its README).

## Acceptance criteria
- [x] A message in many small fragments is cut (guest: dropped, host: room closed); fails before (the relay
      kept buffering), passes after. A single oversized frame is refused by its header. Many small messages
      in one burst still pass (meter resets per message).
- [x] Third room from one address refused with `maxRoomsPerAddress: 2`; the header changes nothing without a
      trusted proxy; behind a trusted proxy each forwarded address counts, a client-made left part does not.
- [x] After N unknown codes even a valid code is refused with `join-limit` and a `no room with code` message;
      another address still joins.
- [x] TCP: a line without end gets `MalformedInput('line too long')` (fails before: no error, endless buffer).
- [x] `dart analyze --fatal-infos`, `dart test` in `packages/klunki_net`; `node --test test/` in `deploy/cloudflare`.

## Not bounded / open
- **Outgoing queue:** a reader that does not read makes `ws.add` queue the other side's lines in the relay
  (dart:io exposes no buffered amount). The idle timeout and the end-to-end keepalive (the slow side's session
  times out and closes) end it eventually; a real cap would need per-socket write accounting.
- **Host's own WebSocket port** (LAN): a frame is capped, a message in many fragments is not (no meter there;
  LAN only, the 10 s hello deadline applies).
- **Strike maps** are pruned every sweep but not capped in size; IPv6 /64 grouping keeps one attacker small.
- The app could show a dedicated "too many tries" text for `join-limit` (needs l10n, 7 locales); today it shows
  "no room with this code", which is what older clients do as well.
- Defaults (20 rooms, 20 unknown codes per 10 min) are a guess for a family relay; CGNAT can put many players
  behind one IPv4 address.

## Definition of done
`dart analyze --fatal-infos` and `dart test` in `packages/klunki_net` pass; Worker tests pass.
