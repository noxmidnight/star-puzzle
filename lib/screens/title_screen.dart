import 'package:material_ui/material_ui.dart';

import '../app_scope.dart';
import '../theme/app_theme.dart';
import '../widgets/starfield.dart';
import 'level_select_screen.dart';
import 'settings_sheet.dart';

class TitleScreen extends StatefulWidget {
  const TitleScreen({super.key});

  @override
  State<TitleScreen> createState() => _TitleScreenState();
}

class _TitleScreenState extends State<TitleScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppScope.of(context).audio.playMusic();
    });
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _start() {
    AppScope.of(context).haptics.selection();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const LevelSelectScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StarfieldBackground(
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: 8,
                right: 8,
                child: IconButton(
                  tooltip: 'Settings',
                  onPressed: () => showSettingsSheet(context),
                  icon: const Icon(Icons.settings_outlined,
                      color: AppColors.text),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _start,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'STAR PUZZLE',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 4,
                            height: 1.05,
                            foreground: Paint()
                              ..shader = const LinearGradient(
                                colors: [
                                  AppColors.star,
                                  AppColors.accentWarm,
                                  AppColors.accent,
                                ],
                              ).createShader(
                                const Rect.fromLTWH(0, 0, 320, 60),
                              ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Constellations',
                          style: TextStyle(
                            fontSize: 20,
                            letterSpacing: 3,
                            color: AppColors.accent,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 48),
                        FadeTransition(
                          opacity: Tween(begin: 0.35, end: 1.0).animate(
                            CurvedAnimation(
                              parent: _pulse,
                              curve: Curves.easeInOut,
                            ),
                          ),
                          child: const Text(
                            'Tap to start',
                            style: TextStyle(
                              fontSize: 16,
                              letterSpacing: 1.4,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
