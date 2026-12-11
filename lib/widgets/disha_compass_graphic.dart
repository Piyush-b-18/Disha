import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/disha_theme.dart';

/// Lightweight custom-painted compass graphic with softly glowing dots.
///
/// Uses only [CustomPainter] and respects the platform's reduced-motion
/// setting.
class DishaCompassGraphic extends StatefulWidget {
  const DishaCompassGraphic({
    super.key,
    this.size = 112,
  });

  final double size;

  @override
  State<DishaCompassGraphic> createState() => _DishaCompassGraphicState();
}

class _DishaCompassGraphicState extends State<DishaCompassGraphic>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (DishaMotion.shouldAnimate(context)) {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    } else {
      _controller.stop();
      _controller.value = 0.25;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _CompassPainter(phase: _controller.value),
            );
          },
        ),
      ),
    );
  }
}

class _CompassPainter extends CustomPainter {
  const _CompassPainter({required this.phase});

  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide / 2;

    // Soft sunrise radial wash behind compass.
    final haloPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          DishaColors.growthGreen.withAlpha(72),
          DishaColors.forest.withAlpha(0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, haloPaint);

    // Outer & inner concentric rings.
    final outerRing = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = DishaColors.mint.withAlpha(66);
    canvas.drawCircle(center, radius * 0.86, outerRing);

    final innerRing = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = DishaColors.borderDark;
    canvas.drawCircle(center, radius * 0.58, innerRing);

    // Subtle tick marks at cardinal points.
    final tickPaint = Paint()
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..color = DishaColors.mutedOnDark.withAlpha(128);
    for (int i = 0; i < 8; i++) {
      final angle = (i * math.pi) / 4;
      final isCardinal = i.isEven;
      final r1 = radius * (isCardinal ? 0.78 : 0.82);
      final r2 = radius * 0.88;
      canvas.drawLine(
        center + Offset(math.cos(angle) * r1, math.sin(angle) * r1),
        center + Offset(math.cos(angle) * r2, math.sin(angle) * r2),
        tickPaint,
      );
    }

    // Glowing dots orbiting calmly around the compass rim.
    const dotAngles = <double>[-0.85, 0.45, 2.15, 3.6];
    for (int i = 0; i < dotAngles.length; i++) {
      final pulse =
          0.55 + 0.45 * math.sin((phase * 2 * math.pi) + (i * math.pi / 2));
      final angle = dotAngles[i];
      final orbitR = i.isEven ? radius * 0.86 : radius * 0.58;
      final dotPos =
          center + Offset(math.cos(angle) * orbitR, math.sin(angle) * orbitR);
      final dotColor = i == 0 ? DishaColors.sunriseOrange : DishaColors.mint;

      canvas.drawCircle(
        dotPos,
        5.5 + 2.5 * pulse,
        Paint()..color = dotColor.withAlpha((56 * pulse).round()),
      );
      canvas.drawCircle(
        dotPos,
        2.6,
        Paint()..color = dotColor.withAlpha((166 + 89 * pulse).round()),
      );
    }

    // Compass needle tilted toward the sunrise direction (-40 degrees).
    canvas.save();
    canvas.translate(center.dx, center.dy);
    final gentleDrift = 0.04 * math.sin(phase * 2 * math.pi);
    canvas.rotate(-math.pi / 4 + gentleDrift);

    final needleLength = radius * 0.54;
    final needleWidth = radius * 0.14;

    final northPath = Path()
      ..moveTo(0, -needleLength)
      ..lineTo(needleWidth, 0)
      ..lineTo(-needleWidth, 0)
      ..close();
    canvas.drawPath(
      northPath,
      Paint()..color = DishaColors.sunriseOrange,
    );

    final southPath = Path()
      ..moveTo(0, needleLength * 0.78)
      ..lineTo(needleWidth * 0.85, 0)
      ..lineTo(-needleWidth * 0.85, 0)
      ..close();
    canvas.drawPath(
      southPath,
      Paint()..color = DishaColors.mint.withAlpha(217),
    );

    // Center hub.
    canvas.drawCircle(
      Offset.zero,
      radius * 0.09,
      Paint()..color = DishaColors.deepForest,
    );
    canvas.drawCircle(
      Offset.zero,
      radius * 0.09,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = DishaColors.softPeach,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CompassPainter oldDelegate) {
    return oldDelegate.phase != phase;
  }
}
