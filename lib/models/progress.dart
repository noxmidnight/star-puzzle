import '../data/constellations.dart';

class PlayerProgress {
  PlayerProgress({
    this.highestUnlocked = 1,
    Set<int>? completedLevels,
  }) : completedLevels = completedLevels ?? <int>{};

  int highestUnlocked;
  final Set<int> completedLevels;

  bool isCompleted(int level) => completedLevels.contains(level);
  bool isUnlocked(int level) => level <= highestUnlocked && level >= 1;

  void markCompleted(int level) {
    completedLevels.add(level);
    if (level >= highestUnlocked && level < kTotalLevels) {
      highestUnlocked = level + 1;
    } else if (level == kTotalLevels) {
      highestUnlocked = kTotalLevels;
    }
  }

  int starsLitInConstellation(int constellationId) {
    final start = firstLevelOfConstellation(constellationId);
    var count = 0;
    for (var i = 0; i < kLevelsPerConstellation; i++) {
      if (completedLevels.contains(start + i)) count++;
    }
    return count;
  }

  bool isConstellationUnlocked(int constellationId) {
    if (constellationId == 0) return true;
    return starsLitInConstellation(constellationId - 1) >=
        kLevelsPerConstellation;
  }

  bool isConstellationComplete(int constellationId) =>
      starsLitInConstellation(constellationId) >= kLevelsPerConstellation;

  Map<String, dynamic> toJson() => {
        'highestUnlocked': highestUnlocked,
        'completedLevels': completedLevels.toList()..sort(),
      };

  factory PlayerProgress.fromJson(Map<String, dynamic>? json) {
    if (json == null) return PlayerProgress();
    try {
      final unlocked = json['highestUnlocked'];
      final completed = json['completedLevels'];
      final set = <int>{};
      if (completed is List) {
        for (final v in completed) {
          if (v is int) {
            set.add(v);
          } else if (v is num) {
            set.add(v.toInt());
          }
        }
      }
      final hu = unlocked is int
          ? unlocked
          : (unlocked is num ? unlocked.toInt() : 1);
      return PlayerProgress(
        highestUnlocked: hu.clamp(1, kTotalLevels),
        completedLevels: set,
      );
    } catch (_) {
      return PlayerProgress();
    }
  }
}
