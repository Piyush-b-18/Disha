import 'package:flutter/material.dart';

import '../theme/disha_theme.dart';

/// Floating "+10 XP" reward badge that rises and fades out when triggered.
class DishaFloatingXp extends StatefulWidget {
  const DishaFloatingXp({
    super.key,
    required this.triggerKey,
    this.label = '+10 XP',
  });

  /// Increment or change this key to replay the float animation.
  final int triggerKey;
  final String label;

  @override
  State<DishaFloatingXp> createState() => _DishaFloatingXpState();
}

class _DishaFloatingXpState extends State<DishaFloatingXp>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: DishaMotion.xpFloat,
    );
  }

  @override
  void didUpdateWidget(covariant DishaFloatingXp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.triggerKey != oldWidget.triggerKey && widget.triggerKey > 0) {
      if (DishaMotion.shouldAnimate(context)) {
        _controller.forward(from: 0);
      } else {
        _controller.value = 1;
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
        builder: (context, child) {
          final t = _controller.value;
          if (t == 0 || t >= 1) {
            return const SizedBox.shrink();
          }
          final dy = -44 * Curves.easeOutCubic.transform(t);
          final opacity = t < 0.2
              ? (t / 0.2)
              : (1 - ((t - 0.2) / 0.8)).clamp(0.0, 1.0);

          return Transform.translate(
            offset: Offset(0, dy),
            child: Opacity(
              opacity: opacity,
              child: child,
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: DishaSpacing.sm,
            vertical: DishaSpacing.xxs,
          ),
          decoration: BoxDecoration(
            color: DishaColors.sunriseOrange,
            borderRadius: DishaRadius.pillBorder,
            boxShadow: DishaSurfaces.floatingShadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.bolt_rounded,
                size: 16,
                color: DishaColors.textOnLight,
              ),
              const SizedBox(width: DishaSpacing.xxs),
              Text(
                widget.label,
                style: DishaTypography.label.copyWith(
                  color: DishaColors.textOnLight,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
