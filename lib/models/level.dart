import 'tube.dart';

class LevelConfig {
  const LevelConfig({
    required this.levelNumber,
    required this.colorCount,
    required this.tubeCount,
    required this.capacity,
    required this.scrambleMoves,
  });

  final int levelNumber;
  final int colorCount;
  final int tubeCount;
  final int capacity;
  final int scrambleMoves;
}

class LevelState {
  LevelState({
    required this.levelNumber,
    required this.tubes,
    required this.colorCount,
  });

  final int levelNumber;
  final List<Tube> tubes;
  final int colorCount;

  LevelState copy() => LevelState(
        levelNumber: levelNumber,
        tubes: tubes.map((t) => t.copy()).toList(),
        colorCount: colorCount,
      );

  /// Won when every tube is empty or a full solid color.
  bool get isWon =>
      tubes.every((t) => t.isSolved) && tubes.any((t) => t.isCompleteSolid);

  /// Compact fingerprint for visited-set in solvers.
  String fingerprint() {
    final parts = tubes.map((t) => t.orbs.join(',')).toList();
    return parts.join('|');
  }
}

class PourMove {
  const PourMove({
    required this.from,
    required this.to,
    required this.color,
    required this.count,
  });

  final int from;
  final int to;
  final int color;
  final int count;
}
