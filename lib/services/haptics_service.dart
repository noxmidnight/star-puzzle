import 'package:flutter/services.dart';

import 'settings_store.dart';

class HapticsService {
  HapticsService(this._settings);

  final SettingsStore _settings;

  Future<void> light() async {
    if (!_settings.vibration) return;
    try {
      await HapticFeedback.lightImpact();
    } catch (_) {}
  }

  Future<void> medium() async {
    if (!_settings.vibration) return;
    try {
      await HapticFeedback.mediumImpact();
    } catch (_) {}
  }

  Future<void> selection() async {
    if (!_settings.vibration) return;
    try {
      await HapticFeedback.selectionClick();
    } catch (_) {}
  }
}
