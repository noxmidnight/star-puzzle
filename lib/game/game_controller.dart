import 'package:flutter/foundation.dart';

import '../models/level.dart';
import '../models/tube.dart';
import 'level_generator.dart';
import 'move_rules.dart';

class GameController extends ChangeNotifier {
  GameController({
    LevelGenerator? generator,
    this.rules = const MoveRules(),
  }) : _generator = generator ?? LevelGenerator();

  final LevelGenerator _generator;
  final MoveRules rules;

  LevelState? _level;
  int? _selected;
  int _moves = 0;
  final List<PourMove> _history = [];
  bool _won = false;

  LevelState? get level => _level;
  int? get selectedIndex => _selected;
  int get moves => _moves;
  bool get isWon => _won;
  bool get canUndo => _history.isNotEmpty;
  List<Tube> get tubes => _level?.tubes ?? const [];

  void loadLevel(int levelNumber) {
    _level = _generator.generate(levelNumber);
    _selected = null;
    _moves = 0;
    _history.clear();
    _won = false;
    notifyListeners();
  }

  void restart() {
    if (_level == null) return;
    loadLevel(_level!.levelNumber);
  }

  /// Tap a tube: select, deselect, or attempt pour.
  void tapTube(int index) {
    if (_level == null || _won) return;
    if (index < 0 || index >= _level!.tubes.length) return;

    if (_selected == null) {
      if (_level!.tubes[index].isEmpty) return;
      _selected = index;
      notifyListeners();
      return;
    }

    if (_selected == index) {
      _selected = null;
      notifyListeners();
      return;
    }

    final move = rules.pour(_level!.tubes, _selected!, index);
    if (move != null) {
      _history.add(move);
      _moves++;
      _selected = null;
      _won = _level!.isWon;
      notifyListeners();
    } else {
      if (!_level!.tubes[index].isEmpty) {
        _selected = index;
      } else {
        _selected = null;
      }
      notifyListeners();
    }
  }

  void undo() {
    if (_level == null || _history.isEmpty) return;
    final move = _history.removeLast();
    rules.reversePour(_level!.tubes, move);
    _moves = (_moves - 1).clamp(0, 1 << 30);
    _selected = null;
    _won = false;
    notifyListeners();
  }

  void clearSelection() {
    if (_selected == null) return;
    _selected = null;
    notifyListeners();
  }
}
