import 'package:flutter_test/flutter_test.dart';
import 'package:star_puzzle/game/move_rules.dart';
import 'package:star_puzzle/models/tube.dart';

void main() {
  const rules = MoveRules();

  test('cannot pour from empty', () {
    final a = Tube();
    final b = Tube();
    expect(rules.pourAmount(a, b), 0);
  });

  test('pours into empty up to capacity / run length', () {
    final from = Tube(orbs: [0, 0, 1, 1]);
    final to = Tube();
    expect(rules.pourAmount(from, to), 2);
    final tubes = [from, to];
    final move = rules.pour(tubes, 0, 1);
    expect(move?.count, 2);
    expect(tubes[0].orbs, [0, 0]);
    expect(tubes[1].orbs, [1, 1]);
  });

  test('rejects mismatched top color', () {
    final from = Tube(orbs: [1]);
    final to = Tube(orbs: [0]);
    expect(rules.canPour(from, to), isFalse);
  });

  test('respects free slots', () {
    final from = Tube(orbs: [2, 2, 2]);
    final to = Tube(orbs: [2, 2, 2]);
    expect(rules.pourAmount(from, to), 1);
  });

  test('reversePour undoes a pour', () {
    final tubes = [
      Tube(orbs: [0, 1, 1]),
      Tube(orbs: [1]),
    ];
    final move = rules.pour(tubes, 0, 1)!;
    expect(tubes[0].orbs, [0]);
    expect(tubes[1].orbs, [1, 1, 1]);
    rules.reversePour(tubes, move);
    expect(tubes[0].orbs, [0, 1, 1]);
    expect(tubes[1].orbs, [1]);
  });
}
