import 'package:material_ui/material_ui.dart';

import 'services/ad_service.dart';
import 'services/audio_service.dart';
import 'services/haptics_service.dart';
import 'services/progress_store.dart';
import 'services/settings_store.dart';

class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.settings,
    required this.progress,
    required this.audio,
    required this.haptics,
    required this.ads,
    required super.child,
  });

  final SettingsStore settings;
  final ProgressStore progress;
  final AudioService audio;
  final HapticsService haptics;
  final AdService ads;

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      settings != oldWidget.settings ||
      progress != oldWidget.progress ||
      audio != oldWidget.audio ||
      haptics != oldWidget.haptics ||
      ads != oldWidget.ads;
}
