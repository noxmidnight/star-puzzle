import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/progress.dart';

class ProgressStore extends ChangeNotifier {
  ProgressStore();

  static const _key = 'progress.v1';

  PlayerProgress progress = PlayerProgress();
  bool _loaded = false;

  bool get isLoaded => _loaded;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw == null || raw.isEmpty) {
        progress = PlayerProgress();
      } else {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          progress = PlayerProgress.fromJson(decoded);
        } else if (decoded is Map) {
          progress = PlayerProgress.fromJson(
            decoded.map((k, v) => MapEntry(k.toString(), v)),
          );
        } else {
          progress = PlayerProgress();
        }
      }
    } catch (_) {
      progress = PlayerProgress();
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, jsonEncode(progress.toJson()));
    } catch (_) {/* ignore */}
  }

  Future<void> completeLevel(int level) async {
    progress.markCompleted(level);
    notifyListeners();
    await save();
  }

  Future<void> reset() async {
    progress = PlayerProgress();
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
    } catch (_) {/* ignore */}
  }

  /// Test helper: load from a raw JSON string (corruption handling).
  void loadFromRaw(String? raw) {
    try {
      if (raw == null || raw.isEmpty) {
        progress = PlayerProgress();
        return;
      }
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        progress = PlayerProgress.fromJson(decoded);
      } else if (decoded is Map) {
        progress = PlayerProgress.fromJson(
          decoded.map((k, v) => MapEntry(k.toString(), v)),
        );
      } else {
        progress = PlayerProgress();
      }
    } catch (_) {
      progress = PlayerProgress();
    }
  }
}
