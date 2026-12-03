import 'package:material_ui/material_ui.dart';

import '../models/tube.dart';
import '../theme/app_theme.dart';
import 'orb_painter.dart';

class TubeWidget extends StatelessWidget {
  const TubeWidget({
    super.key,
    required this.tube,
    required this.selected,
    required this.onTap,
    this.width = 52,
    this.height = 180,
  });

  final Tube tube;
  final bool selected;
  final VoidCallback onTap;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final orbSize = width * 0.72;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, selected ? -10 : 0, 0),
        width: width,
        height: height,
        child: CustomPaint(
          painter: _TubeGlassPainter(selected: selected),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              (width - orbSize) / 2,
              12,
              (width - orbSize) / 2,
              14,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                for (var i = tube.orbs.length - 1; i >= 0; i--)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: OrbWidget(
                      colorId: tube.orbs[i],
                      size: orbSize,
                      selected: selected && i == tube.orbs.length - 1,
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

class _TubeGlassPainter extends CustomPainter {
  _TubeGlassPainter({required this.selected});

  final bool selected;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = RRect.fromRectAndCorners(
      Rect.fromLTWH(2, 4, size.width - 4, size.height - 6),
      topLeft: const Radius.circular(10),
      topRight: const Radius.circular(10),
      bottomLeft: const Radius.circular(18),
      bottomRight: const Radius.circular(18),
    );

    final fill = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withValues(alpha: selected ? 0.14 : 0.08),
          Colors.white.withValues(alpha: 0.03),
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRRect(rect, fill);

    final border = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = selected ? 2.2 : 1.4
      ..color = selected ? AppColors.accent : AppColors.glassBorder;
    canvas.drawRRect(rect, border);

    // Rim highlight
    final rim = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = Colors.white.withValues(alpha: 0.35);
    canvas.drawLine(
      Offset(8, 6),
      Offset(size.width - 8, 6),
      rim,
    );
  }

  @override
  bool shouldRepaint(covariant _TubeGlassPainter oldDelegate) =>
      oldDelegate.selected != selected;
}

/// Tiny legend for colorblind shapes (optional strip).
class ColorLegend extends StatelessWidget {
  const ColorLegend({super.key, required this.colorCount});

  final int colorCount;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 4,
      alignment: WrapAlignment.center,
      children: [
        for (var i = 0; i < colorCount; i++)
          OrbWidget(colorId: i, size: 16),
      ],
    );
  }
}
