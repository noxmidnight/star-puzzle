import '../models/level.dart';
import '../models/tube.dart';

/// Pure pour rules for the color-sort puzzle.
class MoveRules {
  const MoveRules();

  /// How many orbs can pour from [from] onto [to]. 0 if illegal.
  int pourAmount(Tube from, Tube to) {
    if (from.isEmpty) return 0;
    if (identical(from, to)) return 0;
    if (to.isFull) return 0;

    final color = from.topColor!;
    if (!to.isEmpty && to.topColor != color) return 0;

    final run = from.topRunLength();
    final space = to.freeSlots;
    return run < space ? run : space;
  }

  bool canPour(Tube from, Tube to) => pourAmount(from, to) > 0;

  /// Apply pour; returns the move description or null if illegal.
  PourMove? pour(List<Tube> tubes, int fromIndex, int toIndex) {
    if (fromIndex < 0 ||
        toIndex < 0 ||
        fromIndex >= tubes.length ||
        toIndex >= tubes.length ||
        fromIndex == toIndex) {
      return null;
    }
    final from = tubes[fromIndex];
    final to = tubes[toIndex];
    final amount = pourAmount(from, to);
    if (amount <= 0) return null;
    final color = from.topColor!;
    for (var i = 0; i < amount; i++) {
      to.orbs.add(from.orbs.removeLast());
    }
    return PourMove(from: fromIndex, to: toIndex, color: color, count: amount);
  }

  /// Reverse a pour (for undo / generator scramble).
  void reversePour(List<Tube> tubes, PourMove move) {
    final from = tubes[move.from];
    final to = tubes[move.to];
    for (var i = 0; i < move.count; i++) {
      assert(to.orbs.isNotEmpty && to.orbs.last == move.color);
      from.orbs.add(to.orbs.removeLast());
    }
  }

  List<(int, int)> legalPourPairs(List<Tube> tubes) {
    final result = <(int, int)>[];
    for (var i = 0; i < tubes.length; i++) {
      for (var j = 0; j < tubes.length; j++) {
        if (i == j) continue;
        if (canPour(tubes[i], tubes[j])) {
          result.add((i, j));
        }
      }
    }
    return result;
  }
}
