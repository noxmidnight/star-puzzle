import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class StarfieldBackground extends StatefulWidget {
  const StarfieldBackground({super.key, this.child, this.speed = 1.0});

  final Widget? child;
  final double speed;

  @override
  State<StarfieldBackground> createState() => _StarfieldBackgroundState();
}

class _StarfieldBackgroundState extends State<StarfieldBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Star> _stars;

  @override
  void initState() {
    super.initState();
    final rng = Random(42);
    _stars = List.generate(80, (_) {
      return _Star(
        dx: rng.nextDouble(),
        dy: rng.nextDouble(),
        radius: 0.6 + rng.nextDouble() * 1.8,
        phase: rng.nextDouble() * pi * 2,
        twinkle: 0.4 + rng.nextDouble() * 0.6,
      );
    });
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _StarfieldPainter(
            stars: _stars,
            t: _controller.value * widget.speed,
          ),
          child: widget.child,
        );
      },
    );
  }
}

class _Star {
  _Star({
    required this.dx,
    required this.dy,
    required this.radius,
    required this.phase,
    required this.twinkle,
  });

  final double dx;
  final double dy;
  final double radius;
  final double phase;
  final double twinkle;
}

class _StarfieldPainter extends CustomPainter {
  _StarfieldPainter({required this.stars, required this.t});

  final List<_Star> stars;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.navyDeep, AppColors.navy, Color(0xFF122548)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);

    // Soft nebula washes
    final nebula = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40);
    nebula.color = const Color(0x22408AFF);
    canvas.drawCircle(Offset(size.width * 0.2, size.height * 0.3), 120, nebula);
    nebula.color = const Color(0x18FFB86B);
    canvas.drawCircle(Offset(size.width * 0.85, size.height * 0.55), 140, nebula);

    for (final star in stars) {
      final tw = 0.45 +
          0.55 *
              (0.5 +
                  0.5 *
                      sin((t * pi * 2) * star.twinkle + star.phase));
      final paint = Paint()
        ..color = AppColors.star.withValues(alpha: tw)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, star.radius * 0.6);
      canvas.drawCircle(
        Offset(star.dx * size.width, star.dy * size.height),
        star.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StarfieldPainter oldDelegate) =>
      oldDelegate.t != t;
}
