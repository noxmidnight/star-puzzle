import '../models/level.dart';
import '../models/tube.dart';
import 'move_rules.dart';

/// BFS solvability checker used by unit tests.
class LevelSolver {
  LevelSolver({this.rules = const MoveRules()});

  final MoveRules rules;

  /// Returns true if [state] can be solved. Caps explored nodes for safety.
  bool isSolvable(LevelState state, {int maxNodes = 200000}) {
    if (state.isWon) return true;

    final start = _cloneTubes(state.tubes);
    final visited = <String>{_fingerprint(start)};
    final queue = <List<Tube>>[start];
    var nodes = 0;

    while (queue.isNotEmpty) {
      final current = queue.removeAt(0);
      nodes++;
      if (nodes > maxNodes) return false;

      final pairs = rules.legalPourPairs(current);
      for (final pair in pairs) {
        final next = _cloneTubes(current);
        final move = rules.pour(next, pair.$1, pair.$2);
        if (move == null) continue;
        if (_isWon(next)) return true;
        final fp = _fingerprint(next);
        if (visited.add(fp)) {
          queue.add(next);
        }
      }
    }
    return false;
  }

  bool verify(LevelState state) {
    final cells = state.tubes.fold<int>(0, (a, t) => a + t.capacity);
    final maxNodes = cells <= 28 ? 250000 : 80000;
    return isSolvable(state, maxNodes: maxNodes);
  }

  List<Tube> _cloneTubes(List<Tube> tubes) =>
      tubes.map((t) => t.copy()).toList();

  String _fingerprint(List<Tube> tubes) =>
      tubes.map((t) => t.orbs.join(',')).join('|');

  bool _isWon(List<Tube> tubes) =>
      tubes.every((t) => t.isSolved) && tubes.any((t) => t.isCompleteSolid);
}
