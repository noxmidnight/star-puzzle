import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:star_puzzle/app_scope.dart';
import 'package:star_puzzle/screens/title_screen.dart';
import 'package:star_puzzle/services/ad_service.dart';
import 'package:star_puzzle/services/audio_service.dart';
import 'package:star_puzzle/services/haptics_service.dart';
import 'package:star_puzzle/services/progress_store.dart';
import 'package:star_puzzle/services/settings_store.dart';
import 'package:star_puzzle/theme/app_theme.dart';

void main() {
  testWidgets('title screen shows brand and tap to start', (tester) async {
    final settings = SettingsStore();
    final progress = ProgressStore();
    final audio = AudioService(settings);
    final haptics = HapticsService(settings);
    final ads = NoOpAdService();

    await tester.pumpWidget(
      AppScope(
        settings: settings,
        progress: progress,
        audio: audio,
        haptics: haptics,
        ads: ads,
        child: MaterialApp(
          theme: buildAppTheme(),
          home: const TitleScreen(),
        ),
      ),
    );
    await tester.pump();
    expect(find.textContaining('STAR PUZZLE'), findsOneWidget);
    expect(find.text('Tap to start'), findsOneWidget);
    expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
  });
}
