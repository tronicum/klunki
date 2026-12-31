# KLD-133: A malformed request no longer stops the relay

- **ID:** `KLD-133`
- **Title:** A malformed percent escape in a request answers 400 instead of stopping the relay
- **Milestone:** Backlog (relay hardening, see KLD-114)
- **Status:** DONE
- **Depends on:** none
- **Touched paths:**
  - `packages/klunki_net/lib/src/relay/relay_server.dart`
  - `packages/klunki_net/test/relay_test.dart`

## Goal
One HTTP request must never take the relay down. Before this card a WebSocket upgrade to
`/relay?join=%ff` (and, with `--web`, a `GET /%ff`) threw a `FormatException` when the query or the path
was decoded. Nothing caught it in the request handler, so the error reached the zone and `klunki relay`
exited, closing every room. Anyone who could reach the relay could do this, before the club code check.
Found by a full-codebase review (2026-12-31).

## Acceptance criteria
- [x] Every request goes through one handler that catches its errors: a `FormatException` answers 400, any
      other error 500 (if the response can still be written).
- [x] The relay's query is decoded before the WebSocket upgrade, so a malformed query is a plain 400 and
      no upgraded socket is left behind.
- [x] Tests: a malformed query (upgrade and plain HTTP) and a malformed static path answer 400, and the
      relay keeps serving rooms and files afterwards. They fail on the old code with the `FormatException`.
- [x] The real CLI relay answers `HTTP/1.1 400 Bad Request` to the upgrade and keeps running.

## Hints / context
- No wire-format change: `protocolVersion` and `PROTOCOL.md` stay.
- The Cloudflare Worker (`deploy/cloudflare/`) handles each request separately, so a throw there fails only
  that request; not changed here.
- Other relay hardening found by the same review (frame size checked only after buffering, no per-address
  room limit, no join rate limit, no line cap for TCP hosts) is left for a later card: picked up by KLD-136
  (`docs/tasks/KLD-136-relay-resource-limits.md`).

## Definition of done
`dart analyze --fatal-infos` and `dart test` in `packages/klunki_net` pass.
