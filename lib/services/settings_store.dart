import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStore extends ChangeNotifier {
  SettingsStore();

  static const _kMusic = 'settings.music';
  static const _kSfx = 'settings.sfx';
  static const _kVibration = 'settings.vibration';

  bool music = true;
  bool sfx = true;
  bool vibration = true;
  bool _loaded = false;

  bool get isLoaded => _loaded;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      music = prefs.getBool(_kMusic) ?? true;
      sfx = prefs.getBool(_kSfx) ?? true;
      vibration = prefs.getBool(_kVibration) ?? true;
    } catch (_) {
      music = true;
      sfx = true;
      vibration = true;
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> setMusic(bool value) async {
    music = value;
    notifyListeners();
    await _persist(_kMusic, value);
  }

  Future<void> setSfx(bool value) async {
    sfx = value;
    notifyListeners();
    await _persist(_kSfx, value);
  }

  Future<void> setVibration(bool value) async {
    vibration = value;
    notifyListeners();
    await _persist(_kVibration, value);
  }

  Future<void> _persist(String key, bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(key, value);
    } catch (_) {/* ignore */}
  }
}
