import 'package:material_ui/material_ui.dart';

import '../app_scope.dart';
import '../data/constellations.dart';
import '../theme/app_theme.dart';
import '../widgets/constellation_card.dart';
import '../widgets/starfield.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    return AnimatedBuilder(
      animation: scope.progress,
      builder: (context, _) {
        final progress = scope.progress.progress;
        return Scaffold(
          body: StarfieldBackground(
            speed: 0.5,
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).maybePop(),
                          icon: const Icon(Icons.arrow_back),
                        ),
                        const Expanded(
                          child: Text(
                            'Constellation Gallery',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 4, 20, 12),
                    child: Text(
                      'Clear levels to light each star. Finish a card to unlock the next sky.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: kConstellations.length,
                      itemBuilder: (context, index) {
                        final def = kConstellations[index];
                        final unlocked =
                            progress.isConstellationUnlocked(def.id);
                        final lit = unlocked
                            ? progress.starsLitInConstellation(def.id)
                            : -1;
                        return ConstellationCardView(
                          def: def,
                          starsLit: lit,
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
