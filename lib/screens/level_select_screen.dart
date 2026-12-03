import 'package:material_ui/material_ui.dart';

import '../app_scope.dart';
import '../data/constellations.dart';
import '../theme/app_theme.dart';
import '../widgets/constellation_card.dart';
import '../widgets/starfield.dart';
import 'gallery_screen.dart';
import 'game_screen.dart';
import 'settings_sheet.dart';

class LevelSelectScreen extends StatelessWidget {
  const LevelSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    return AnimatedBuilder(
      animation: scope.progress,
      builder: (context, _) {
        final progress = scope.progress.progress;
        final currentLevel = progress.highestUnlocked.clamp(1, kTotalLevels);
        final constellation = constellationForLevel(currentLevel);
        final lit = progress.starsLitInConstellation(constellation.id);

        return Scaffold(
          body: StarfieldBackground(
            speed: 0.6,
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => showSettingsSheet(context),
                          icon: const Icon(Icons.settings_outlined),
                        ),
                        const Expanded(
                          child: Text(
                            'Levels',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Constellation gallery',
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const GalleryScreen(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.auto_awesome_outlined),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: SizedBox(
                      height: 160,
                      child: ConstellationCardView(
                        def: constellation,
                        starsLit: lit,
                        compact: true,
                      ),
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1,
                      ),
                      itemCount: kTotalLevels,
                      itemBuilder: (context, index) {
                        final level = index + 1;
                        final unlocked = progress.isUnlocked(level);
                        final completed = progress.isCompleted(level);
                        return _LevelChip(
                          level: level,
                          unlocked: unlocked,
                          completed: completed,
                          onTap: unlocked
                              ? () {
                                  scope.haptics.selection();
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          GameScreen(levelNumber: level),
                                    ),
                                  );
                                }
                              : null,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LevelChip extends StatelessWidget {
  const _LevelChip({
    required this.level,
    required this.unlocked,
    required this.completed,
    this.onTap,
  });

  final int level;
  final bool unlocked;
  final bool completed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bg = !unlocked
        ? AppColors.navyMid.withValues(alpha: 0.5)
        : completed
            ? const Color(0xFF1E4A3A)
            : const Color(0xFF16345A);
    final border = completed
        ? AppColors.accentWarm
        : unlocked
            ? AppColors.accent.withValues(alpha: 0.5)
            : AppColors.glassBorder;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border),
          ),
          child: Stack(
            children: [
              Center(
                child: Text(
                  '$level',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: unlocked ? AppColors.text : AppColors.textMuted,
                  ),
                ),
              ),
              if (completed)
                const Positioned(
                  top: 4,
                  right: 4,
                  child: Icon(Icons.star, size: 12, color: AppColors.accentWarm),
                ),
              if (!unlocked)
                const Positioned(
                  bottom: 4,
                  right: 4,
                  child: Icon(Icons.lock, size: 12, color: AppColors.textMuted),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
