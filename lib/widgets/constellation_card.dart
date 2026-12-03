import 'package:material_ui/material_ui.dart';

import '../data/constellations.dart';
import '../theme/app_theme.dart';

enum ConstellationCardState { locked, partial, complete }

class ConstellationCardView extends StatelessWidget {
  const ConstellationCardView({
    super.key,
    required this.def,
    required this.starsLit,
    this.compact = false,
    this.onTap,
  });

  final ConstellationDef def;
  final int starsLit;
  final bool compact;
  final VoidCallback? onTap;

  ConstellationCardState get state {
    if (starsLit <= 0 && onTap == null) {
      // caller controls locked via starsLit negative sentinel? use explicit
    }
    if (starsLit < 0) return ConstellationCardState.locked;
    if (starsLit >= kLevelsPerConstellation) {
      return ConstellationCardState.complete;
    }
    if (starsLit == 0) return ConstellationCardState.partial;
    return ConstellationCardState.partial;
  }

  @override
  Widget build(BuildContext context) {
    final locked = starsLit < 0;
    final lit = locked ? 0 : starsLit.clamp(0, kLevelsPerConstellation);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: locked
                  ? const [Color(0xFF0A1424), Color(0xFF121C2E)]
                  : const [Color(0xFF102445), Color(0xFF1A3560)],
            ),
            border: Border.all(
              color: locked
                  ? AppColors.glassBorder
                  : AppColors.accent.withValues(alpha: 0.45),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(compact ? 10 : 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        locked ? '???' : def.name,
                        style: TextStyle(
                          fontSize: compact ? 14 : 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.6,
                          color: locked
                              ? AppColors.textMuted
                              : AppColors.text,
                        ),
                      ),
                    ),
                    Text(
                      locked
                          ? 'Locked'
                          : '$lit / $kLevelsPerConstellation',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: compact ? 8 : 12),
                Expanded(
                  child: CustomPaint(
                    painter: ConstellationPainter(
                      def: def,
                      starsLit: lit,
                      locked: locked,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ConstellationPainter extends CustomPainter {
  ConstellationPainter({
    required this.def,
    required this.starsLit,
    required this.locked,
  });

  final ConstellationDef def;
  final int starsLit;
  final bool locked;

  @override
  void paint(Canvas canvas, Size size) {
    final points = def.starOffsets
        .map((o) => Offset(o.$1 * size.width, o.$2 * size.height))
        .toList();

    // Lines between consecutive lit stars (silhouette for locked).
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = locked
          ? Colors.white.withValues(alpha: 0.12)
          : AppColors.accent.withValues(alpha: 0.55);

    for (var i = 0; i < points.length - 1; i++) {
      if (!locked && i >= starsLit) break;
      canvas.drawLine(points[i], points[i + 1], line);
    }

    for (var i = 0; i < points.length; i++) {
      final lit = !locked && i < starsLit;
      final paint = Paint()
        ..color = locked
            ? Colors.white.withValues(alpha: 0.15)
            : (lit ? AppColors.star : Colors.white.withValues(alpha: 0.25));
      if (lit) {
        canvas.drawCircle(
          points[i],
          6,
          Paint()
            ..color = AppColors.accentWarm.withValues(alpha: 0.35)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
        );
      }
      canvas.drawCircle(points[i], lit ? 3.5 : 2.5, paint);
    }
  }

  @override
  bool shouldRepaint(covariant ConstellationPainter oldDelegate) =>
      oldDelegate.starsLit != starsLit || oldDelegate.locked != locked;
}
