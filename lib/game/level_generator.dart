import 'dart:math';

import '../data/constellations.dart';
import '../models/level.dart';
import '../models/tube.dart';
import 'move_rules.dart';

/// Deterministic, solvable-by-construction level generator.
///
/// Scrambles by applying single-orb pours that obey color/capacity rules.
/// Reversing those pours restores a solved board; player moves (full top-runs)
/// are a superset, so every level remains solvable.
class LevelGenerator {
  LevelGenerator({this.rules = const MoveRules()});

  final MoveRules rules;
  static const int capacity = 4;

  /// Seed derived solely from level number for reproducibility.
  int seedFor(int level) => level * 7919 + 104729;

  LevelConfig configFor(int level) {
    final n = level.clamp(1, kTotalLevels);
    final colorCount = (3 + ((n - 1) ~/ 22)).clamp(3, 10);
    final tubeCount = colorCount + 2;
    final scrambleMoves = 20 + n * 3 + colorCount * 4;
    return LevelConfig(
      levelNumber: n,
      colorCount: colorCount,
      tubeCount: tubeCount,
      capacity: capacity,
      scrambleMoves: scrambleMoves,
    );
  }

  /// Generates a level. When [scrambleOut] is provided, records the pours
  /// applied from the solved state (reversing them restores a win).
  LevelState generate(int level, {List<PourMove>? scrambleOut}) {
    final config = configFor(level);
    final rng = Random(seedFor(level));
    final tubes = <Tube>[];

    for (var c = 0; c < config.colorCount; c++) {
      tubes.add(Tube(orbs: List.filled(capacity, c), capacity: capacity));
    }
    while (tubes.length < config.tubeCount) {
      tubes.add(Tube(capacity: capacity));
    }

    var applied = 0;
    var guard = 0;
    final maxGuard = config.scrambleMoves * 50;
    while (applied < config.scrambleMoves && guard < maxGuard) {
      guard++;
      final move = _singleOrbPour(tubes, rng);
      if (move == null) continue;
      scrambleOut?.add(move);
      applied++;
    }

    var unsolveGuard = 0;
    while (_isWon(tubes) && config.levelNumber > 1 && unsolveGuard < 100) {
      unsolveGuard++;
      final move = _singleOrbPour(tubes, rng);
      if (move == null) break;
      scrambleOut?.add(move);
    }

    return LevelState(
      levelNumber: config.levelNumber,
      tubes: tubes,
      colorCount: config.colorCount,
    );
  }

  /// Pour exactly one top orb if destination is empty or matching and has space.
  PourMove? _singleOrbPour(List<Tube> tubes, Random rng) {
    final sources = <int>[
      for (var i = 0; i < tubes.length; i++)
        if (!tubes[i].isEmpty) i,
    ];
    if (sources.isEmpty) return null;
    sources.shuffle(rng);

    for (final fromIndex in sources) {
      final from = tubes[fromIndex];
      final color = from.topColor!;
      final dests = <int>[
        for (var j = 0; j < tubes.length; j++)
          if (j != fromIndex &&
              !tubes[j].isFull &&
              (tubes[j].isEmpty || tubes[j].topColor == color))
            j,
      ];
      if (dests.isEmpty) continue;
      final toIndex = dests[rng.nextInt(dests.length)];
      tubes[toIndex].orbs.add(from.orbs.removeLast());
      return PourMove(from: fromIndex, to: toIndex, color: color, count: 1);
    }
    return null;
  }

  bool _isWon(List<Tube> tubes) =>
      tubes.every((t) => t.isSolved) && tubes.any((t) => t.isCompleteSolid);
}
