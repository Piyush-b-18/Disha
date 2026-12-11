import 'package:flutter/material.dart';

import '../theme/disha_theme.dart';

/// 12px high rounded animated progress bar in Growth Green (#178A5B).
class DishaProgressBar extends StatelessWidget {
  const DishaProgressBar({
    super.key,
    required this.progress,
    this.trackColor = DishaColors.mint,
    this.fillColor = DishaColors.growthGreen,
    this.semanticsLabel,
  });

  /// Value clamped between 0.0 and 1.0.
  final double progress;
  final Color trackColor;
  final Color fillColor;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    final animate = DishaMotion.shouldAnimate(context);

    return Semantics(
      label: semanticsLabel,
      value: '${(clamped * 100).round()}%',
      child: Container(
        height: DishaSpacing.progressBarHeight,
        width: double.infinity,
        decoration: BoxDecoration(
          color: trackColor,
          borderRadius: DishaRadius.pillBorder,
        ),
        clipBehavior: Clip.antiAlias,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: animate ? 0 : clamped, end: clamped),
          duration: animate ? const Duration(milliseconds: 550) : Duration.zero,
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            return FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: value.clamp(0.0, 1.0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: fillColor,
                  borderRadius: DishaRadius.pillBorder,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
