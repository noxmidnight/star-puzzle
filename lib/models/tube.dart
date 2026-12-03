/// A single tube holding orbs from bottom (index 0) to top (last).
class Tube {
  Tube({List<int>? orbs, this.capacity = 4})
      : orbs = List<int>.from(orbs ?? const []);

  final int capacity;
  final List<int> orbs;

  bool get isEmpty => orbs.isEmpty;
  bool get isFull => orbs.length >= capacity;
  int get freeSlots => capacity - orbs.length;
  int? get topColor => isEmpty ? null : orbs.last;

  /// Contiguous run of the same color at the top.
  int topRunLength() {
    if (isEmpty) return 0;
    final color = orbs.last;
    var count = 0;
    for (var i = orbs.length - 1; i >= 0; i--) {
      if (orbs[i] != color) break;
      count++;
    }
    return count;
  }

  /// Empty or completely filled with one color (win-condition tube).
  bool get isSolved {
    if (isEmpty) return true;
    if (orbs.length != capacity) return false;
    final c = orbs.first;
    return orbs.every((o) => o == c);
  }

  bool get isUniformOrEmpty {
    if (isEmpty) return true;
    final c = orbs.first;
    return orbs.every((o) => o == c);
  }

  /// Full tube of a single color (not empty).
  bool get isCompleteSolid =>
      !isEmpty && orbs.length == capacity && isUniformOrEmpty;

  Tube copy() => Tube(orbs: orbs, capacity: capacity);

  @override
  String toString() => 'Tube($orbs)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Tube &&
          capacity == other.capacity &&
          _listEq(orbs, other.orbs);

  @override
  int get hashCode => Object.hash(capacity, Object.hashAll(orbs));
}

bool _listEq(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
