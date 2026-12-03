import 'package:flutter_test/flutter_test.dart';
import 'package:star_puzzle/data/constellations.dart';
import 'package:star_puzzle/game/level_generator.dart';
import 'package:star_puzzle/game/move_rules.dart';
import 'package:star_puzzle/game/solver.dart';
import 'package:star_puzzle/models/level.dart';

void main() {
  final generator = LevelGenerator();
  const rules = MoveRules();
  final solver = LevelSolver();

  test('levels 1-200 are deterministic and solvable by scramble reversal', () {
    for (var level = 1; level <= kTotalLevels; level++) {
      final scramble = <PourMove>[];
      final a = generator.generate(level, scrambleOut: scramble);
      final b = generator.generate(level);
      expect(a.fingerprint(), b.fingerprint(),
          reason: 'level $level not deterministic');

      // Reversing scramble must restore a won board.
      final tubes = a.copy().tubes;
      for (final move in scramble.reversed) {
        rules.reversePour(tubes, move);
      }
      final restored = LevelState(
        levelNumber: level,
        tubes: tubes,
        colorCount: a.colorCount,
      );
      expect(restored.isWon, isTrue, reason: 'level $level not solvable');

      if (level > 1) {
        expect(a.isWon, isFalse, reason: 'level $level already solved');
      }
    }
  });

  test('BFS confirms solvability for early curve levels', () {
    for (final level in [1, 2, 5, 10, 15, 20, 25, 30]) {
      final state = generator.generate(level);
      expect(solver.verify(state), isTrue, reason: 'BFS failed level $level');
    }
  });

  test('difficulty grows colors and tubes', () {
    final early = generator.configFor(1);
    final late = generator.configFor(200);
    expect(early.colorCount, 3);
    expect(early.tubeCount, 5);
    expect(late.colorCount, 10);
    expect(late.tubeCount, 12);
    expect(early.capacity, 4);
  });

  test('constellation mapping covers 200 levels', () {
    expect(kConstellations.length * kLevelsPerConstellation, kTotalLevels);
    expect(constellationForLevel(1).name, 'Orion');
    expect(constellationForLevel(11).name, 'Ursa Major');
    expect(constellationForLevel(200).id, 19);
  });
}
