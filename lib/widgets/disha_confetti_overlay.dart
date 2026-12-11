import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/disha_theme.dart';

/// Short celebratory confetti burst built with [CustomPainter].
///
/// Designed for low-end Android performance and skipped cleanly when
/// the user enables "remove animations".
class DishaConfettiOverlay extends StatefulWidget {
  const DishaConfettiOverlay({
    super.key,
    required this.triggerKey,
  });

  final int triggerKey;

  @override
  State<DishaConfettiOverlay> createState() => _DishaConfettiOverlayState();
}

class _DishaConfettiOverlayState extends State<DishaConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_ConfettiParticle> _particles;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: DishaMotion.confetti,
    );
    _particles = _generateParticles();
  }

  List<_ConfettiParticle> _generateParticles() {
    final rng = math.Random(42);
    const palette = [
      DishaColors.sunriseOrange,
      DishaColors.growthGreen,
      DishaColors.mint,
      DishaColors.softPeach,
    ];
    return List.generate(22, (index) {
      final spreadAngle = -math.pi / 2 + (rng.nextDouble() - 0.5) * 1.45;
      return _ConfettiParticle(
        angle: spreadAngle,
        speed: 110 + rng.nextDouble() * 140,
        size: 6 + rng.nextDouble() * 5,
        spin: (rng.nextDouble() - 0.5) * 8,
        color: palette[index % palette.length],
        isCircle: index % 3 == 0,
      );
    });
  }

  @override
  void didUpdateWidget(covariant DishaConfettiOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.triggerKey != oldWidget.triggerKey && widget.triggerKey > 0) {
      if (DishaMotion.shouldAnimate(context)) {
        _controller.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.triggerKey == 0) {
      return const SizedBox.shrink();
    }

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          if (_controller.value == 0 || _controller.value >= 1) {
            return const SizedBox.shrink();
          }
          return RepaintBoundary(
            child: CustomPaint(
              painter: _ConfettiPainter(
                progress: _controller.value,
                particles: _particles,
              ),
              child: const SizedBox.expand(),
            ),
          );
        },
      ),
    );
  }
}

class _ConfettiParticle {
  const _ConfettiParticle({
    required this.angle,
    required this.speed,
    required this.size,
    required this.spin,
    required this.color,
    required this.isCircle,
  });

  final double angle;
  final double speed;
  final double size;
  final double spin;
  final Color color;
  final bool isCircle;
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter({
    required this.progress,
    required this.particles,
  });

  final double progress;
  final List<_ConfettiParticle> particles;

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width * 0.5, size.height * 0.52);
    final fade = (1 - Curves.easeIn.transform(progress)).clamp(0.0, 1.0);
    final gravity = 260 * progress * progress;

    for (final p in particles) {
      final distance = p.speed * Curves.easeOutCubic.transform(progress);
      final dx = math.cos(p.angle) * distance;
      final dy = math.sin(p.angle) * distance + gravity;
      final pos = origin + Offset(dx, dy);

      final paint = Paint()
        ..color = p.color.withAlpha((fade * 255).round());

      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(p.spin * progress);
      if (p.isCircle) {
        canvas.drawCircle(Offset.zero, p.size * 0.5, paint);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size,
              height: p.size * 0.55,
            ),
            const Radius.circular(2),
          ),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
