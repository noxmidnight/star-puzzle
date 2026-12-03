import 'package:flutter_test/flutter_test.dart';
import 'package:star_puzzle/models/progress.dart';
import 'package:star_puzzle/services/progress_store.dart';

void main() {
  test('markCompleted unlocks next level and lights constellation', () {
    final p = PlayerProgress();
    expect(p.isUnlocked(1), isTrue);
    expect(p.isUnlocked(2), isFalse);
    p.markCompleted(1);
    expect(p.isCompleted(1), isTrue);
    expect(p.highestUnlocked, 2);
    expect(p.starsLitInConstellation(0), 1);
  });

  test('fromJson falls back on corruption', () {
    expect(PlayerProgress.fromJson(null).highestUnlocked, 1);
    expect(PlayerProgress.fromJson({'highestUnlocked': 'nope'}).highestUnlocked,
        1);

    final store = ProgressStore();
    store.loadFromRaw('{not-json');
    expect(store.progress.highestUnlocked, 1);

    store.loadFromRaw('{"highestUnlocked":3,"completedLevels":[1,2]}');
    expect(store.progress.highestUnlocked, 3);
    expect(store.progress.isCompleted(2), isTrue);
  });

  test('round-trip json', () {
    final p = PlayerProgress(highestUnlocked: 4, completedLevels: {1, 2, 3});
    final again = PlayerProgress.fromJson(p.toJson());
    expect(again.highestUnlocked, 4);
    expect(again.completedLevels, {1, 2, 3});
  });

  test('constellation unlock requires previous card complete', () {
    final p = PlayerProgress();
    expect(p.isConstellationUnlocked(0), isTrue);
    expect(p.isConstellationUnlocked(1), isFalse);
    for (var i = 1; i <= 10; i++) {
      p.markCompleted(i);
    }
    expect(p.isConstellationComplete(0), isTrue);
    expect(p.isConstellationUnlocked(1), isTrue);
  });
}
