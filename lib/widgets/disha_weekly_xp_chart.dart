import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../state/disha_app_state.dart';
import '../theme/disha_theme.dart';
import 'scroll_reveal.dart';

/// 7-day rolling XP summary chart drawn with [CustomPainter].
///
/// Past days use Growth Green (#178A5B) and Today uses Sunrise Orange (#FF9A2E).
/// Respects the phone's "remove animations" setting.
class DishaWeeklyXpChart extends StatelessWidget {
  const DishaWeeklyXpChart({
    super.key,
    required this.points,
    required this.strings,
  });

  final List<DailyXpPoint> points;
  final DishaStrings strings;

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);
    final weeklySum = points.fold<int>(0, (acc, p) => acc + p.xp);
    final maxXp = points.fold<int>(20, (acc, p) => math.max(acc, p.xp));

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DishaSpacing.md),
      decoration: DishaSurfaces.lightCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.weeklyXpTitle,
                      maxLines: 2,
                      softWrap: true,
                      style: DishaTypography.h2.copyWith(
                        color: DishaColors.textOnLight,
                      ),
                    ),
                    Text(
                      strings.weeklyXpSubtitle,
                      maxLines: 2,
                      softWrap: true,
                      style: DishaTypography.label.copyWith(
                        color: DishaColors.mutedOnLight,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: DishaSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: DishaSpacing.sm,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: DishaColors.softPeach,
                  borderRadius: DishaRadius.pillBorder,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.bolt_rounded,
                      size: 16,
                      color: DishaColors.textOnLight,
                    ),
                    const SizedBox(width: 2),
                    DishaCountUpNumber(
                      target: weeklySum,
                      style: DishaTypography.label.copyWith(
                        color: DishaColors.textOnLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      ' XP',
                      style: DishaTypography.label.copyWith(
                        color: DishaColors.textOnLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: DishaSpacing.md),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: animate ? 0 : 1, end: 1),
            duration:
                animate ? const Duration(milliseconds: 650) : Duration.zero,
            curve: Curves.easeOutCubic,
            builder: (context, t, _) {
              return SizedBox(
                height: 120,
                width: double.infinity,
                child: CustomPaint(
                  painter: _WeeklyBarPainter(
                    points: points,
                    maxXp: maxXp,
                    progress: t,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: DishaSpacing.xs),
          Row(
            children: points.map((p) {
              return Expanded(
                child: Column(
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '${p.xp}',
                        style: DishaTypography.label.copyWith(
                          fontSize: 12,
                          fontWeight:
                              p.isToday ? FontWeight.w700 : FontWeight.w500,
                          color: p.isToday
                              ? DishaColors.deepForest
                              : DishaColors.mutedOnLight,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        p.dayLabel,
                        maxLines: 1,
                        style: DishaTypography.label.copyWith(
                          fontSize: 12.5,
                          fontWeight:
                              p.isToday ? FontWeight.w700 : FontWeight.w500,
                          color: p.isToday
                              ? DishaColors.sunriseOrangeEdge
                              : DishaColors.mutedOnLight,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _WeeklyBarPainter extends CustomPainter {
  const _WeeklyBarPainter({
    required this.points,
    required this.maxXp,
    required this.progress,
  });

  final List<DailyXpPoint> points;
  final int maxXp;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    final colWidth = size.width / points.length;
    final barWidth = math.min(24.0, colWidth * 0.52);
    const trackRadius = Radius.circular(999);

    for (int i = 0; i < points.length; i++) {
      final point = points[i];
      final cx = colWidth * i + colWidth / 2;
      final trackRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - barWidth / 2, 4, barWidth, size.height - 8),
        trackRadius,
      );
      canvas.drawRRect(
        trackRect,
        Paint()..color = DishaColors.mint.withAlpha(155),
      );

      final ratio = (point.xp / math.max(1, maxXp)).clamp(0.08, 1.0) * progress;
      final fillHeight = (size.height - 8) * ratio;
      final fillTop = size.height - 4 - fillHeight;
      final fillRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - barWidth / 2, fillTop, barWidth, fillHeight),
        trackRadius,
      );
      canvas.drawRRect(
        fillRect,
        Paint()
          ..color = point.isToday
              ? DishaColors.sunriseOrange
              : DishaColors.growthGreen,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WeeklyBarPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.maxXp != maxXp ||
        oldDelegate.points != points;
  }
}
