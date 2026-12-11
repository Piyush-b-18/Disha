import 'package:flutter/material.dart';

import '../theme/disha_theme.dart';
import 'disha_button.dart';

/// Reusable loading, empty, and error state cards following Disha Sunrise Path
/// depth and accessibility rules (never colour alone; always icon + label).
class DishaLoadingCard extends StatelessWidget {
  const DishaLoadingCard({
    super.key,
    this.label = 'Loading...',
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: Container(
        padding: const EdgeInsets.all(DishaSpacing.md),
        decoration: DishaSurfaces.lightCard(),
        child: Row(
          children: [
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(
                  DishaColors.growthGreen,
                ),
              ),
            ),
            const SizedBox(width: DishaSpacing.md),
            Expanded(
              child: Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: DishaTypography.body.copyWith(
                  color: DishaColors.mutedOnLight,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DishaEmptyStateCard extends StatelessWidget {
  const DishaEmptyStateCard({
    super.key,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.icon = Icons.explore_outlined,
  });

  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DishaSpacing.lg),
      decoration: DishaSurfaces.lightCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: DishaColors.mint,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: DishaColors.deepForest, size: 24),
          ),
          const SizedBox(height: DishaSpacing.md),
          Text(
            title,
            style: DishaTypography.h2.copyWith(color: DishaColors.textOnLight),
          ),
          const SizedBox(height: DishaSpacing.xs),
          Text(
            message,
            style: DishaTypography.body.copyWith(
              color: DishaColors.mutedOnLight,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: DishaSpacing.md),
            DishaButton(label: actionLabel!, onPressed: onAction),
          ],
        ],
      ),
    );
  }
}

class DishaErrorStateCard extends StatelessWidget {
  const DishaErrorStateCard({
    super.key,
    required this.title,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String title;
  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DishaSpacing.lg),
      decoration: DishaSurfaces.lightCard(
        color: DishaColors.cardLight,
        borderColor: DishaColors.error,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: DishaSpacing.sm,
              vertical: DishaSpacing.xxs,
            ),
            decoration: BoxDecoration(
              color: DishaColors.errorSurface,
              borderRadius: DishaRadius.pillBorder,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  color: DishaColors.error,
                  size: 18,
                ),
                const SizedBox(width: DishaSpacing.xs),
                Text(
                  title,
                  style: DishaTypography.label.copyWith(
                    color: DishaColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: DishaSpacing.sm),
          Text(
            message,
            style: DishaTypography.body.copyWith(
              color: DishaColors.textOnLight,
            ),
          ),
          const SizedBox(height: DishaSpacing.md),
          DishaButton(
            label: retryLabel,
            onPressed: onRetry,
            variant: DishaButtonVariant.reward,
            leadingIcon: Icons.refresh_rounded,
          ),
        ],
      ),
    );
  }
}
