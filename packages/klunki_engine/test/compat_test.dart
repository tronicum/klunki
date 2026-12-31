import 'package:klunki_engine/klunki_engine.dart';
import 'package:test/test.dart';

/// KLD-085: the build compatibility fingerprint.
void main() {
  // Golden values. A change here means old and new builds can no longer
  // play this game together: intended only together with a rules or deck
  // change (bump GameSpec.rulesVersion / QuartettDeck.revision too). Print
  // the current values with `dart run tool/print_fingerprints.dart`.
  // KLD-072: every game with a seed or a random setup moved to the engine PRNG
  // (rules +1: Quartett, Schiffe, GoStrategy, Wortgewandt, Mau-Mau, Mäxchen,
  // Ausgewürfelt, Baulöwe).
  const golden = {
    'connect4': (1, 1, '282ff8588e55894fee40310288ba4cd3'),
    'muehle': (1, 1, '11dc77e785302ff02798301f8c3e6ca2'),
    'quartett-trumpf/cars': (3, 1, '378d71ae1272e96537ba43c00efe4312'),
    'quartett-trumpf/trains': (3, 2, '27d8444e107ce25df18d9dcff7083ea7'),
    'quartett-trumpf/rockets': (3, 2, 'fcbe8f667602a34eba264ab20115b388'),
    'quartett-trumpf/planes': (3, 2, '1e09887644babc40be5c137ef613d1cf'),
    'quartett-sets/cars': (2, 1, '9929298ad7256ca5d6a59621440e6709'),
    'quartett-sets/trains': (2, 2, 'b5a57d4235755cb6e9482c01b516c22c'),
    'quartett-sets/rockets': (2, 2, '6f2b13617f2f9f61c7c306f4ce7cb278'),
    'quartett-sets/planes': (2, 2, 'a3abec801f5a7a83862d97aad08e7ee4'),
    // KLD-128: the animal deck (a new key; the other decks are unchanged).
    'quartett-trumpf/animals': (3, 1, 'a0666990df1bfd774cf35988b068dc19'),
    'quartett-sets/animals': (2, 1, 'db4b4d798fe84244ee21605d11dc565d'),
    // KLD-129: the motorcycle deck (a new key; the other decks are unchanged).
    'quartett-trumpf/motorcycles': (3, 1, 'bf77621dd6cc02cf1354fc97fa3c054b'),
    'quartett-sets/motorcycles': (2, 1, '83edc4fccac415797e5482825a9a4ab4'),
    // KLD-130: the special vehicle deck (a new key; the other decks are unchanged).
    'quartett-trumpf/special': (3, 1, 'bfffc914107dbba224d4b32c3a3eea4e'),
    'quartett-sets/special': (2, 1, 'ae25b59d29c99ab5323d8a69c5b28cd6'),
    // Rules 3 (KLD-134): no ship length on a plain hit.
    'schiffe': (3, 1, '372bb8310b020f23ee9328eb838c0a4c'),
    'gostrategy': (2, 1, 'd1b9bdcaf3d263cb700033edd0c0cf3e'),
    // Rules 4 (KLD-126): the clock (`clock` config, `timeout` and pause moves).
    'chess': (4, 1, '5f2d81a850dc003d33424219c180126a'),
    // Rules 7 (KLD-132): more tile sets, per-set folding, right-to-left reading.
    'wordtiles': (7, 1, '0afd4aafecd500e40f76cab613a71cac'),
    'maumau': (2, 1, '70ca586971256574b6ae28af6fdb38b4'),
    // Rules 2 (KLD-121 step 2): 2–4 seats and "Unbegrenzte Leben"; rules 3:
    // "Spiel beenden" over the network by agreement.
    'maexchen': (4, 1, '2bdb761a0b8eb3f4ea54c9156bfda505'),
    'dicesheet': (2, 1, 'efb31c5c6fa32b9e12e025988708b559'),
    // KLD-060: Baulöwe, keyed by board theme (revision = theme revision).
    'property/berlin': (2, 3, '9f4b3eec2e6d9b0890c6f560ebfc184f'),
    'property/fantasie': (2, 2, '3664969ad91efaf5af4b4128233f0866'),
    // KLD-131: Rauswurf (a new key).
    'ludo': (1, 1, '2fe86e8133f14bf692a097e108fa1ffd'),
  };

  test('golden fingerprint per game and deck', () {
    final all = allFingerprints();
    expect(all.keys.toSet(), golden.keys.toSet(), reason: 'a new game or deck needs a golden value');
    for (final MapEntry(:key, value: (rules, rev, content)) in golden.entries) {
      expect(all[key], GameFingerprint(rules: rules, revision: rev, content: content), reason: key);
    }
  });

  test('keys: game id, plus the deck for Quartett (null = default deck); the seed does not matter', () {
    expect(compatKey(const GameConfig('connect4', seed: 9)), 'connect4');
    expect(compatKey(const GameConfig('connect4', deck: 'rockets')), 'connect4');
    expect(compatKey(const GameConfig('quartett-trumpf')), 'quartett-trumpf/cars');
    expect(compatKey(const GameConfig('quartett-sets', seed: 3, deck: 'planes')), 'quartett-sets/planes');
    expect(fingerprintOf(const GameConfig('quartett-trumpf', seed: 1, deck: 'rockets')),
        fingerprintOf(const GameConfig('quartett-trumpf', seed: 2, deck: 'rockets')));
    expect(fingerprintOf(const GameConfig('quartett-trumpf')), fingerprintOf(const GameConfig('quartett-trumpf', deck: 'cars')));
  });

  test('unknown game or deck: no fingerprint', () {
    expect(fingerprintOf(const GameConfig('backgammon')), isNull);
    expect(fingerprintOf(const GameConfig('quartett-trumpf', deck: 'ships')), isNull);
  });

  test('stable: computed twice, same value; JSON round trip', () {
    final a = allFingerprints(), b = allFingerprints();
    expect(a, b);
    for (final f in a.values) {
      expect(GameFingerprint.tryParse(f.toJson()), f);
      expect(f.content, matches(RegExp(r'^[0-9a-f]{32}$')));
    }
    expect(catalogFingerprint(), catalogFingerprint());
    expect(catalogFingerprint(), matches(RegExp(r'^[0-9a-f]{8}$')));
    expect(GameFingerprint.tryParse(null), isNull);
    expect(GameFingerprint.tryParse({'rules': '1', 'rev': 1, 'content': 'x'}), isNull);
  });

  group('content hash of a deck', () {
    final rockets = QuartettDeck.rockets;
    final base = contentHash('quartett-trumpf', rockets);

    test('equals the registered deck when rebuilt from its own data', () {
      expect(contentHash('quartett-trumpf', _rebuild(rockets)), base);
    });

    test('changes with a stat value', () {
      expect(contentHash('quartett-trumpf', _rebuild(rockets, value: (c, s) => c.id == 'A1' && s.id == 'flights')),
          isNot(base));
    });

    test('changes with higherWins, the stat order, a stat id, a card name', () {
      expect(contentHash('quartett-trumpf', _rebuild(rockets, stats: [
        for (final s in rockets.stats) s.id == 'leoT' ? _copy(s, higherWins: !s.higherWins) : s,
      ])), isNot(base));
      expect(contentHash('quartett-trumpf', _rebuild(rockets, stats: rockets.stats.reversed.toList())), isNot(base));
      expect(contentHash('quartett-trumpf', _rebuild(rockets, stats: [
        for (final s in rockets.stats) s.id == 'flights' ? _copy(s, id: 'firstFlight') : s,
      ])), isNot(base));
      expect(contentHash('quartett-trumpf', _rebuild(rockets, name: (c) => c.id == 'B2' ? '${c.name}X' : c.name)),
          isNot(base));
    });

    test('ignores presentation: labels, units, formats, set and deck names, revision', () {
      final restyled = QuartettDeck.build(
        id: rockets.id,
        name: 'Rockets (photos)',
        revision: 99,
        stats: [
          for (final s in rockets.stats)
            QuartettStat(id: s.id, label: '${s.label}!', unit: 'u', higherWins: s.higherWins, decimals: 3, fixedDecimals: true),
        ],
        setNames: {for (final k in rockets.setNames.keys) k: 'Set $k'},
        rows: [for (final c in rockets.cards) (c.id, c.name, [for (final s in rockets.stats) c.stats[s.id]!])],
      );
      expect(contentHash('quartett-trumpf', restyled), base);
      // Card photos, Wikipedia links and image credits live in the app
      // (quartett_media_data.dart), not in the engine: they cannot reach
      // the hash at all.
    });

    test('whole-number values hash the same as doubles (VM vs. browser)', () {
      final doubles = _rebuild(rockets, asDouble: true);
      expect(contentHash('quartett-trumpf', doubles), base);
    });

    test('the deck differs per game mode and per deck', () {
      expect(contentHash('quartett-sets', rockets), isNot(base));
      expect(contentHash('quartett-trumpf', QuartettDeck.planes), isNot(base));
    });
  });
}

QuartettStat _copy(QuartettStat s, {String? id, bool? higherWins}) => QuartettStat(
    id: id ?? s.id,
    label: s.label,
    unit: s.unit,
    higherWins: higherWins ?? s.higherWins,
    decimals: s.decimals,
    fixedDecimals: s.fixedDecimals,
    isYear: s.isYear);

/// [deck] built again from its own data, optionally changed: one value +1
/// where [value] says so, other [stats] (same order of values), other
/// [name]s, every value as a double.
QuartettDeck _rebuild(QuartettDeck deck,
    {bool Function(Card, QuartettStat)? value,
    List<QuartettStat>? stats,
    String Function(Card)? name,
    bool asDouble = false}) {
  final order = deck.stats;
  return QuartettDeck.build(
    id: deck.id,
    name: deck.name,
    revision: deck.revision,
    stats: stats ?? order,
    setNames: deck.setNames,
    rows: [
      for (final c in deck.cards)
        (
          c.id,
          name?.call(c) ?? c.name,
          [
            for (final s in stats ?? order)
              () {
                final orig = order.where((o) => o.id == s.id).firstOrNull ?? order[(stats ?? order).indexOf(s)];
                final v = c.stats[orig.id]! + ((value?.call(c, s) ?? false) ? 1 : 0);
                return asDouble ? v.toDouble() : v;
              }(),
          ]
        ),
    ],
  );
}
