import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../data/palette.dart';

class OrbPainter extends CustomPainter {
  OrbPainter({required this.orbColor, this.selected = false});

  final OrbColor orbColor;
  final bool selected;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = min(size.width, size.height) / 2;

    if (selected) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = orbColor.color.withValues(alpha: 0.35)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }

    final glow = Paint()
      ..color = orbColor.color.withValues(alpha: 0.45)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawCircle(c, r * 0.92, glow);

    final body = Paint()
      ..shader = RadialGradient(
        colors: [
          Color.lerp(orbColor.color, Colors.white, 0.35)!,
          orbColor.color,
          Color.lerp(orbColor.color, Colors.black, 0.25)!,
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(Rect.fromCircle(center: c, radius: r * 0.85));
    canvas.drawCircle(c, r * 0.82, body);

    // Colorblind shape glyph
    final glyph = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..style = PaintingStyle.fill;
    _drawShape(canvas, c, r * 0.42, orbColor.shape, glyph);
  }

  void _drawShape(
    Canvas canvas,
    Offset c,
    double r,
    OrbShape shape,
    Paint paint,
  ) {
    final path = Path();
    switch (shape) {
      case OrbShape.circle:
        canvas.drawCircle(c, r * 0.55, paint);
        return;
      case OrbShape.diamond:
        path.moveTo(c.dx, c.dy - r);
        path.lineTo(c.dx + r * 0.7, c.dy);
        path.lineTo(c.dx, c.dy + r);
        path.lineTo(c.dx - r * 0.7, c.dy);
        path.close();
        break;
      case OrbShape.triangle:
        path.moveTo(c.dx, c.dy - r);
        path.lineTo(c.dx + r * 0.9, c.dy + r * 0.75);
        path.lineTo(c.dx - r * 0.9, c.dy + r * 0.75);
        path.close();
        break;
      case OrbShape.square:
        path.addRRect(RRect.fromRectAndRadius(
          Rect.fromCenter(center: c, width: r * 1.4, height: r * 1.4),
          const Radius.circular(2),
        ));
        break;
      case OrbShape.star:
        _star(path, c, r, 5);
        break;
      case OrbShape.hexagon:
        for (var i = 0; i < 6; i++) {
          final a = -pi / 2 + i * pi / 3;
          final p = Offset(c.dx + cos(a) * r, c.dy + sin(a) * r);
          if (i == 0) {
            path.moveTo(p.dx, p.dy);
          } else {
            path.lineTo(p.dx, p.dy);
          }
        }
        path.close();
        break;
      case OrbShape.cross:
        final w = r * 0.35;
        path.addRect(Rect.fromCenter(center: c, width: w, height: r * 1.6));
        path.addRect(Rect.fromCenter(center: c, width: r * 1.6, height: w));
        break;
      case OrbShape.crescent:
        path.moveTo(c.dx, c.dy - r * 0.85);
        path.arcToPoint(
          Offset(c.dx, c.dy + r * 0.85),
          radius: Radius.circular(r * 0.85),
          largeArc: true,
        );
        path.arcToPoint(
          Offset(c.dx, c.dy - r * 0.85),
          radius: Radius.circular(r * 0.55),
          clockwise: false,
        );
        path.close();
        break;
      case OrbShape.pentagon:
        for (var i = 0; i < 5; i++) {
          final a = -pi / 2 + i * 2 * pi / 5;
          final p = Offset(c.dx + cos(a) * r, c.dy + sin(a) * r);
          if (i == 0) {
            path.moveTo(p.dx, p.dy);
          } else {
            path.lineTo(p.dx, p.dy);
          }
        }
        path.close();
        break;
      case OrbShape.heart:
        path.moveTo(c.dx, c.dy + r * 0.7);
        path.cubicTo(c.dx + r * 1.2, c.dy - r * 0.1, c.dx + r * 0.5,
            c.dy - r * 1.1, c.dx, c.dy - r * 0.35);
        path.cubicTo(c.dx - r * 0.5, c.dy - r * 1.1, c.dx - r * 1.2,
            c.dy - r * 0.1, c.dx, c.dy + r * 0.7);
        break;
    }
    canvas.drawPath(path, paint);
  }

  void _star(Path path, Offset c, double r, int points) {
    final inner = r * 0.45;
    for (var i = 0; i < points * 2; i++) {
      final rad = i.isEven ? r : inner;
      final a = -pi / 2 + i * pi / points;
      final p = Offset(c.dx + cos(a) * rad, c.dy + sin(a) * rad);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();
  }

  @override
  bool shouldRepaint(covariant OrbPainter oldDelegate) =>
      oldDelegate.orbColor.id != orbColor.id ||
      oldDelegate.selected != selected;
}

class OrbWidget extends StatelessWidget {
  const OrbWidget({
    super.key,
    required this.colorId,
    this.size = 28,
    this.selected = false,
  });

  final int colorId;
  final double size;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: OrbPainter(orbColor: orbById(colorId), selected: selected),
    );
  }
}
