import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../state/disha_app_state.dart';
import '../theme/disha_theme.dart';
import '../widgets/disha_button.dart';
import '../widgets/disha_option_card.dart';
import '../widgets/disha_progress_bar.dart';
import '../widgets/disha_state_views.dart';
import '../widgets/disha_weekly_xp_chart.dart';
import '../widgets/scroll_reveal.dart';

/// Light, simple profile screen with avatar, level, XP, badge grid,
/// language selector, and class selector.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.appState,
  });

  final DishaAppState appState;

  @override
  Widget build(BuildContext context) {
    final strings = DishaStrings.of(appState.language);
    final levelProgress = ((appState.totalXp % 500) / 500).clamp(0.15, 1.0);
    final badges = strings.badges;

    return Scaffold(
      backgroundColor: DishaColors.lightBackground,
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(
            DishaSpacing.screenPadding,
            DishaSpacing.md,
            DishaSpacing.screenPadding,
            DishaSpacing.xl,
          ),
          children: [
            Text(
              strings.profileTitle,
              style: DishaTypography.h1.copyWith(
                color: DishaColors.textOnLight,
              ),
            ),
            const SizedBox(height: DishaSpacing.md),
            // Avatar, Level, XP summary card.
            Container(
              padding: const EdgeInsets.all(DishaSpacing.md),
              decoration: DishaSurfaces.lightCard(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: DishaColors.highlightGradient,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: DishaColors.growthGreen,
                            width: 2,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          appState.userName.isNotEmpty
                              ? appState.userName.characters.first
                              : 'A',
                          style: DishaTypography.h1.copyWith(
                            color: DishaColors.deepForest,
                          ),
                        ),
                      ),
                      const SizedBox(width: DishaSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              appState.userName,
                              maxLines: 2,
                              softWrap: true,
                              style: DishaTypography.h2.copyWith(
                                color: DishaColors.textOnLight,
                              ),
                            ),
                            if (appState.userContact.isNotEmpty) ...[
                              Text(
                                appState.userContact,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: DishaTypography.label.copyWith(
                                  color: DishaColors.mutedOnLight,
                                ),
                              ),
                            ],
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: DishaSpacing.xs,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: DishaColors.mint,
                                borderRadius: DishaRadius.pillBorder,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.wb_sunny_rounded,
                                    size: 14,
                                    color: DishaColors.deepForest,
                                  ),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: Text(
                                      strings.profileLevelTitle,
                                      maxLines: 2,
                                      softWrap: true,
                                      overflow: TextOverflow.ellipsis,
                                      style: DishaTypography.label.copyWith(
                                        color: DishaColors.deepForest,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: DishaSpacing.md),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          strings.totalXpLabel,
                          maxLines: 2,
                          softWrap: true,
                          style: DishaTypography.label.copyWith(
                            color: DishaColors.mutedOnLight,
                          ),
                        ),
                      ),
                      const SizedBox(width: DishaSpacing.xs),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              DishaCountUpNumber(
                                target: appState.totalXp,
                                formatThousands: true,
                                style: DishaTypography.h2.copyWith(
                                  color: DishaColors.textOnLight,
                                ),
                              ),
                              Text(
                                ' XP',
                                style: DishaTypography.label.copyWith(
                                  color: DishaColors.growthGreen,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: DishaSpacing.xs),
                  DishaProgressBar(
                    progress: levelProgress,
                    semanticsLabel: strings.profileLevelTitle,
                  ),
                  const SizedBox(height: DishaSpacing.xs),
                  Text(
                    strings.profileNextLevelHint,
                    style: DishaTypography.label.copyWith(
                      color: DishaColors.mutedOnLight,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DishaSpacing.lg),
            // Badge Grid (2x2).
            Text(
              strings.profileBadgesTitle,
              style: DishaTypography.h2.copyWith(
                color: DishaColors.textOnLight,
              ),
            ),
            const SizedBox(height: DishaSpacing.sm),
            _BadgeRow(
              left: badges[0],
              right: badges[1],
              earnedLabel: strings.badgeEarnedLabel,
              lockedLabel: strings.badgeLockedLabel,
            ),
            const SizedBox(height: DishaSpacing.sm),
            _BadgeRow(
              left: badges[2],
              right: badges[3].copyWithUnlocked(
                appState.earnedBadgesCount >= 4,
              ),
              earnedLabel: strings.badgeEarnedLabel,
              lockedLabel: strings.badgeLockedLabel,
            ),
            const SizedBox(height: DishaSpacing.lg),
            // Language Selector.
            Text(
              strings.profileLanguageTitle,
              style: DishaTypography.h2.copyWith(
                color: DishaColors.textOnLight,
              ),
            ),
            const SizedBox(height: DishaSpacing.sm),
            for (final lang in DishaLanguage.values) ...[
              DishaOptionCard(
                compact: true,
                leadingIcon: Icons.translate_rounded,
                label: lang.nativeName,
                isSelected: appState.language == lang,
                onTap: () => appState.setLanguage(lang),
              ),
              const SizedBox(height: DishaSpacing.xs),
            ],
            const SizedBox(height: DishaSpacing.md),
            // Class Selector (2x2).
            Text(
              strings.profileClassTitle,
              style: DishaTypography.h2.copyWith(
                color: DishaColors.textOnLight,
              ),
            ),
            const SizedBox(height: DishaSpacing.sm),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: DishaOptionCard(
                      compact: true,
                      label: strings.classPrefix(9),
                      isSelected: appState.studentClass == 9,
                      onTap: () => appState.setStudentClass(9),
                    ),
                  ),
                  const SizedBox(width: DishaSpacing.sm),
                  Expanded(
                    child: DishaOptionCard(
                      compact: true,
                      label: strings.classPrefix(10),
                      isSelected: appState.studentClass == 10,
                      onTap: () => appState.setStudentClass(10),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DishaSpacing.sm),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: DishaOptionCard(
                      compact: true,
                      label: strings.classPrefix(11),
                      isSelected: appState.studentClass == 11,
                      onTap: () => appState.setStudentClass(11),
                    ),
                  ),
                  const SizedBox(width: DishaSpacing.sm),
                  Expanded(
                    child: DishaOptionCard(
                      compact: true,
                      label: strings.classPrefix(12),
                      isSelected: appState.studentClass == 12,
                      onTap: () => appState.setStudentClass(12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DishaSpacing.lg),
            // Weekly XP & Activity Summary Chart.
            DishaWeeklyXpChart(
              points: appState.weeklyXpPoints(strings),
              strings: strings,
            ),
            const SizedBox(height: DishaSpacing.lg),
            // Activity Tracker.
            Text(
              strings.activityTitle,
              style: DishaTypography.h2.copyWith(
                color: DishaColors.textOnLight,
              ),
            ),
            const SizedBox(height: DishaSpacing.sm),
            if (appState.activities.isEmpty)
              DishaEmptyStateCard(
                title: strings.activityEmptyTitle,
                message: strings.activityEmptyMsg,
                icon: Icons.history_rounded,
              )
            else
              Container(
                padding: const EdgeInsets.all(DishaSpacing.md),
                decoration: DishaSurfaces.lightCard(),
                child: Column(
                  children: [
                    for (int i = 0;
                        i < appState.activities.take(6).length;
                        i++) ...[
                      _ActivityTile(
                        entry: appState.activities[i],
                        justNowLabel: strings.justNowLabel,
                      ),
                      if (i < appState.activities.take(6).length - 1)
                        const Divider(height: DishaSpacing.md),
                    ],
                  ],
                ),
              ),
            const SizedBox(height: DishaSpacing.lg),
            DishaButton(
              label: strings.signOutBtn,
              variant: DishaButtonVariant.reward,
              leadingIcon: Icons.logout_rounded,
              onPressed: appState.logout,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.entry,
    required this.justNowLabel,
  });

  final ActivityEntry entry;
  final String justNowLabel;

  IconData _iconForKind(ActivityKind kind) {
    switch (kind) {
      case ActivityKind.login:
        return Icons.login_rounded;
      case ActivityKind.step:
        return Icons.wb_sunny_rounded;
      case ActivityKind.quiz:
        return Icons.explore_rounded;
      case ActivityKind.roadmap:
        return Icons.route_rounded;
      case ActivityKind.lesson:
        return Icons.menu_book_rounded;
      case ActivityKind.ai:
        return Icons.auto_awesome_rounded;
      case ActivityKind.settings:
        return Icons.tune_rounded;
    }
  }

  String _formatTime() {
    final diff = DateTime.now().difference(entry.timestamp);
    if (diff.inMinutes < 1) return justNowLabel;
    if (diff.inHours < 1) return '${diff.inMinutes}m';
    return '${diff.inHours}h';
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: DishaColors.mint,
            shape: BoxShape.circle,
          ),
          child: Icon(
            _iconForKind(entry.kind),
            size: 18,
            color: DishaColors.deepForest,
          ),
        ),
        const SizedBox(width: DishaSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.title,
                maxLines: 2,
                softWrap: true,
                style: DishaTypography.label.copyWith(
                  color: DishaColors.textOnLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _formatTime(),
                style: DishaTypography.label.copyWith(
                  fontSize: 12.5,
                  color: DishaColors.mutedOnLight,
                ),
              ),
            ],
          ),
        ),
        if (entry.xpDelta > 0) ...[
          const SizedBox(width: DishaSpacing.xs),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: DishaSpacing.xs,
              vertical: 3,
            ),
            decoration: BoxDecoration(
              color: DishaColors.softPeach,
              borderRadius: DishaRadius.pillBorder,
            ),
            child: Text(
              '+${entry.xpDelta} XP',
              style: DishaTypography.label.copyWith(
                fontSize: 12.5,
                color: DishaColors.textOnLight,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

extension on BadgeCopy {
  BadgeCopy copyWithUnlocked(bool nextUnlocked) {
    return BadgeCopy(
      emoji: emoji,
      title: title,
      unlocked: unlocked || nextUnlocked,
    );
  }
}

class _BadgeRow extends StatelessWidget {
  const _BadgeRow({
    required this.left,
    required this.right,
    required this.earnedLabel,
    required this.lockedLabel,
  });

  final BadgeCopy left;
  final BadgeCopy right;
  final String earnedLabel;
  final String lockedLabel;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _BadgeCard(
              badge: left,
              earnedLabel: earnedLabel,
              lockedLabel: lockedLabel,
            ),
          ),
          const SizedBox(width: DishaSpacing.sm),
          Expanded(
            child: _BadgeCard(
              badge: right,
              earnedLabel: earnedLabel,
              lockedLabel: lockedLabel,
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  const _BadgeCard({
    required this.badge,
    required this.earnedLabel,
    required this.lockedLabel,
  });

  final BadgeCopy badge;
  final String earnedLabel;
  final String lockedLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DishaSpacing.md),
      decoration: DishaSurfaces.lightCard(
        color: badge.unlocked
            ? DishaColors.cardLight
            : DishaColors.lightBackground,
        borderColor: badge.unlocked ? null : DishaColors.borderLight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Opacity(
                opacity: badge.unlocked ? 1 : 0.45,
                child: Text(badge.emoji, style: const TextStyle(fontSize: 28)),
              ),
              Icon(
                badge.unlocked
                    ? Icons.check_circle_rounded
                    : Icons.lock_outline_rounded,
                size: 18,
                color: badge.unlocked
                    ? DishaColors.growthGreen
                    : DishaColors.locked,
              ),
            ],
          ),
          const SizedBox(height: DishaSpacing.sm),
          Text(
            badge.title,
            maxLines: 2,
            softWrap: true,
            style: DishaTypography.button.copyWith(
              fontSize: 16,
              color: badge.unlocked
                  ? DishaColors.textOnLight
                  : DishaColors.mutedOnLight,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            badge.unlocked ? earnedLabel : lockedLabel,
            style: DishaTypography.label.copyWith(
              fontSize: 12.5,
              color: badge.unlocked
                  ? DishaColors.growthGreen
                  : DishaColors.mutedOnLight,
            ),
          ),
        ],
      ),
    );
  }
}
