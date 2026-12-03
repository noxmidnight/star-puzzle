import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'app_scope.dart';
import 'screens/title_screen.dart';
import 'services/ad_service.dart';
import 'services/audio_service.dart';
import 'services/haptics_service.dart';
import 'services/progress_store.dart';
import 'services/settings_store.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  final settings = SettingsStore();
  final progress = ProgressStore();
  await Future.wait([settings.load(), progress.load()]);

  final audio = AudioService(settings);
  await audio.init();
  final haptics = HapticsService(settings);
  final ads = NoOpAdService();
  await ads.init();

  runApp(
    StarPuzzleApp(
      settings: settings,
      progress: progress,
      audio: audio,
      haptics: haptics,
      ads: ads,
    ),
  );
}

class StarPuzzleApp extends StatelessWidget {
  const StarPuzzleApp({
    super.key,
    required this.settings,
    required this.progress,
    required this.audio,
    required this.haptics,
    required this.ads,
  });

  final SettingsStore settings;
  final ProgressStore progress;
  final AudioService audio;
  final HapticsService haptics;
  final AdService ads;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      settings: settings,
      progress: progress,
      audio: audio,
      haptics: haptics,
      ads: ads,
      child: MaterialApp(
        title: 'Star Puzzle: Constellations',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: const TitleScreen(),
      ),
    );
  }
}
