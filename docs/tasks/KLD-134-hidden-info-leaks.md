# KLD-134: Two hidden-information leaks (GoStrategy setup draft, Schiffe hit length)

- **ID:** `KLD-134`
- **Title:** The GoStrategy setup draft no longer comes from the game seed; a Schiffe hit no longer tells the ship length
- **Milestone:** M3
- **Status:** DONE
- **Depends on:** KLD-072 (engine PRNG, `secureSeed`), KLD-081 (GoStrategy setup on the board), KLD-085 (fingerprint)
- **Touched paths:**
  - `klunki/lib/ui/games/gostrategy/gostrategy_board.dart` (`goSetupSeed`), `klunki/lib/ui/games/schiffe/schiffe_setup.dart`
  - `packages/klunki_engine/lib/schiffe.dart`, `packages/klunki_engine/lib/registry.dart` (schiffe rules 3),
    `packages/klunki_engine/lib/debug/schiffe_text.dart`
  - `packages/klunki_engine/test/{schiffe,compat}_test.dart`, `klunki/test/ui/games/{gostrategy,schiffe}_screen_test.dart`
  - `packages/klunki_net/PROTOCOL.md`, `AGENTS.md`, `CHANGELOG.md`

## Goal
A modified client learns nothing from these two sources any more:

1. **GoStrategy.** Each player's pre-filled setup draft was `randomSetup(config.seed * 2 + (A ? 0 : 1))`. The
   config (with the seed: `GoStrategyRedaction.secretSeed` is false) goes to the guest in `welcome`, so a
   modified guest could compute the host's draft, which many players confirm unchanged. In a browser,
   `seed * 2 + 1` is above 2^53 for half of all 53-bit seeds and is not exact there; rounding to even
   gives `seed * 2` for about half of those, so for about a quarter of all seeds an unmodified browser guest got
   the host's own arrangement as its draft. Now every draft and every "shuffle"
   comes from a fresh `secureSeed()` on the device (`goSetupSeed`, a test seam); nothing of it goes over the
   wire before the player confirms (the confirmed setup is the move, redacted to `{action: setup}` as before).
   Schiffe's "Zufällig" now uses `secureSeed()` too instead of `Random().nextInt(1 << 31)` (it never used the
   game seed; this only removes the weak source). No engine change, no rules bump for this part.
2. **Schiffe.** The `fire` event payload carried `ship: <length>` on a plain `hit`, and payloads are not
   redacted; the UI shows the length only once sunk. Now `ship` is only in a `sunk` payload. Changed event JSON:
   schiffe rules version 2 → 3, fingerprint golden updated (content hash unchanged), PROTOCOL.md describes the
   shot result.

## Acceptance criteria
- [x] Engine test: a hit payload has no `ship` (fails before the fix); sunk still has it.
- [x] Widget test: the drafts are not the old seed-derived ones, A's and B's differ (also for seed 2^53 − 1),
      and with `goSetupSeed` fixed they do not depend on the game seed.
- [x] Existing GoStrategy setup tests use the seam instead of `config.seed * 2`.
- [x] Schiffe rules 3, goldens, AGENTS.md table, PROTOCOL.md, CHANGELOG.

## Hints / context
- Saves (KLD-079) store the rules version; a Schiffe save from rules 2 is offered for deletion only
  (`SavedGame.isOutdated`), like every other rules bump. Old and new builds refuse to play Schiffe together.
- Readers of the `ship` field: `schiffe_board.dart` (extra-shot banner, only for `sunk`),
  `schiffe_describe.dart` (history, `sunk` only), the debug console (now "hit!" without a name).
- The screenshot tests still submit `randomSetup(c.config.seed * 2)` directly: that is a test fixture
  (a submitted setup), not the draft, and it does not leak anything.

## Definition of done
Engine, net and the touched app tests pass; `flutter analyze` clean.
