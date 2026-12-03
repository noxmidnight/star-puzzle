import 'package:flutter_test/flutter_test.dart';
import 'package:star_puzzle/game/game_controller.dart';
import 'package:star_puzzle/game/move_rules.dart';
import 'package:star_puzzle/models/level.dart';
import 'package:star_puzzle/models/tube.dart';

void main() {
  test('undo restores prior tube state and decrements moves', () {
    final controller = GameController();
    // Inject a tiny handmade level via load then overwrite tubes.
    controller.loadLevel(1);
    final tubes = [
      Tube(orbs: [0, 0, 1, 1]),
      Tube(orbs: [1, 1]),
      Tube(),
    ];
    controller.level!.tubes
      ..clear()
      ..addAll(tubes);

    controller.tapTube(0);
    expect(controller.selectedIndex, 0);
    controller.tapTube(2); // pour 1,1 into empty
    expect(controller.moves, 1);
    expect(controller.canUndo, isTrue);
    expect(controller.tubes[2].orbs, [1, 1]);

    controller.undo();
    expect(controller.moves, 0);
    expect(controller.tubes[0].orbs, [0, 0, 1, 1]);
    expect(controller.tubes[2].orbs, isEmpty);
  });

  test('win detection when all tubes full-solid or empty', () {
    const rules = MoveRules();
    final state = LevelState(
      levelNumber: 1,
      colorCount: 2,
      tubes: [
        Tube(orbs: [0, 0, 0, 0]),
        Tube(orbs: [1, 1, 1, 1]),
        Tube(),
      ],
    );
    expect(state.isWon, isTrue);

    final partialUniform = LevelState(
      levelNumber: 1,
      colorCount: 2,
      tubes: [
        Tube(orbs: [0, 0, 0]),
        Tube(orbs: [0]),
        Tube(orbs: [1, 1, 1, 1]),
      ],
    );
    expect(partialUniform.isWon, isFalse);

    final unfinished = LevelState(
      levelNumber: 1,
      colorCount: 2,
      tubes: [
        Tube(orbs: [0, 0, 1]),
        Tube(orbs: [1, 1, 0]),
        Tube(),
      ],
    );
    expect(unfinished.isWon, isFalse);
    expect(rules.legalPourPairs(unfinished.tubes), isNotEmpty);
  });

  test('restart reloads same level number', () {
    final controller = GameController();
    controller.loadLevel(5);
    final fp = controller.level!.fingerprint();
    controller.tapTube(0);
    controller.restart();
    expect(controller.level!.levelNumber, 5);
    expect(controller.moves, 0);
    expect(controller.level!.fingerprint(), fp);
  });
}
