# KLD-135: Chess draw offer never blocks the offerer; no guest reconnect after the host left

- **ID:** `KLD-135`
- **Title:** Chess: a move takes an open draw offer back (an unanswered offer lost on time); guest: no reconnect on resume after the host left for good
- **Milestone:** M3
- **Status:** DONE
- **Depends on:** KLD-059 (draw offer), KLD-126 (chess clock), KLD-120 (resume / reconnect)
- **Touched paths:**
  - `packages/klunki_engine/lib/{chess,registry}.dart`, `test/{chess,chess_clock,compat}_test.dart`
  - `packages/klunki_net/PROTOCOL.md`, `test/{chess_net,chess_clock_net}_test.dart`
  - `klunki/lib/ui/games/chess/chess_board.dart`, `klunki/lib/transport/network_transport.dart`
  - `klunki/lib/l10n/**` (`rulesChessDraw`), `klunki/test/ui/games/chess_network_test.dart`,
    `klunki/test/transport/network_resume_test.dart`, `klunki/test/e2e/live_ui/chess_adapter.dart` (comment)

## Goal
Two bugs from a code review.

1. **Chess with a clock: an unanswered draw offer lost on time.** While an offer was open the offerer (the
   player to move) could not move, and there was no way to take the offer back. The clock kept running, the
   opponent could ignore the offer, and the host's `timeout` move was then accepted. The only way out was to
   resign.
2. **Guest reconnects after the host left for good.** `NetworkTransport.appResumed` started the automatic
   reconnect whenever the guest was not connected, without the `_shouldReconnect(reason)` check used on a
   disconnect. Host leaves, guest puts the app in the background and back: the "left" banner turned into a
   reconnect spinner.

## Design choice (draw offer)
As over the board: an offer never blocks the offerer. While it is open the offerer may make a normal move,
and that move takes the offer back (engine payload `drawWithdrawn: 'a'|'b'`). No new button, no new move,
no new UI text: the pieces simply stay movable, and the opponent's answer dialog closes when the move
arrives (it already closes when the offer is gone). The rules page says it in one more sentence
("Wer anbietet, darf trotzdem weiterziehen. Dann gilt das Angebot nicht mehr."). An explicit "take back"
button was not added: it would be one more control for a child and is not needed once moving works.

Network race (host-authoritative order decides): an answer that reaches the host after the offerer's move
finds no open offer and is refused (`illegal move`; the answering device does not ask again because the
offer is gone); a move after the answer is an ordinary move, or the game is already drawn.

Hot-seat is unchanged in practice: the answer dialog opens at once on the same device.

This changes which moves are accepted, so chess `rulesVersion` 4 → 5 (fingerprint golden updated; older
builds refuse to play chess with this one).

## Acceptance criteria
- [x] Engine: with an open offer (and a clock) the offerer's board move is accepted and withdraws the
      offer; a later accept is refused (`chess_clock_test.dart`, fails before the fix).
- [x] Network (klunki_net): the offerer moves on, a late accept is `illegal move`, both sides agree.
- [x] App: the host's pieces stay movable with its offer open; the guest's dialog closes
      (`chess_network_test.dart`).
- [x] Chess rules version 5, compat golden, PROTOCOL.md, AGENTS.md row, rules text in 7 locales.
- [x] Guest: resuming after the host said goodbye starts no reconnect, short or long pause
      (`network_resume_test.dart`, fails before the fix).

## Hints / context
The live-UI chess adapter still lets the offerer wait for the answer (valid under the new rules too); a
crossing move/answer would need the adapter to accept a refused move, left for later.
