import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../state/disha_app_state.dart';
import '../theme/disha_theme.dart';
import '../widgets/disha_button.dart';
import '../widgets/disha_confetti_overlay.dart';
import '../widgets/disha_state_views.dart';
import '../widgets/scroll_reveal.dart';

/// Light, simple 2-minute lesson library with category chips, XP pills,
/// and a 28px bottom sheet reader.
class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    required this.appState,
  });

  final DishaAppState appState;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

enum _LearnFilter { all, paths, skills, done }

class _LearnScreenState extends State<LearnScreen> {
  _LearnFilter _filter = _LearnFilter.all;
  int _confettiKey = 0;

  void _openLessonSheet(
    BuildContext context,
    DishaStrings strings,
    LessonCopy lesson,
    bool isDone,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: DishaColors.cardLight,
      shape: RoundedRectangleBorder(borderRadius: DishaRadius.bottomSheetBorder),
      builder: (sheetContext) {
        final maxSheetHeight = MediaQuery.sizeOf(sheetContext).height * 0.85;
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxSheetHeight),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                DishaSpacing.screenPadding,
                DishaSpacing.md,
                DishaSpacing.screenPadding,
                DishaSpacing.lg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: DishaColors.borderLight,
                        borderRadius: DishaRadius.pillBorder,
                      ),
                    ),
                  ),
                  const SizedBox(height: DishaSpacing.md),
                  Row(
                    children: [
                      Text(lesson.emoji, style: const TextStyle(fontSize: 30)),
                      const SizedBox(width: DishaSpacing.sm),
                      Expanded(
                        child: Text(
                          lesson.title,
                          style: DishaTypography.h1.copyWith(
                            color: DishaColors.textOnLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: DishaSpacing.md),
                  for (final point in lesson.takeaways) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 5),
                          child: Icon(
                            Icons.check_circle_rounded,
                            size: 18,
                            color: DishaColors.growthGreen,
                          ),
                        ),
                        const SizedBox(width: DishaSpacing.xs),
                        Expanded(
                          child: Text(
                            point,
                            style: DishaTypography.body.copyWith(
                              color: DishaColors.textOnLight,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: DishaSpacing.sm),
                  ],
                  const SizedBox(height: DishaSpacing.md),
                  DishaButton(
                    label: isDone
                        ? strings.learnCompletedChip
                        : strings.learnMarkDone,
                    leadingIcon:
                        isDone ? Icons.check_rounded : Icons.bolt_rounded,
                    onPressed: isDone
                        ? null
                        : () {
                            Navigator.of(sheetContext).pop();
                            widget.appState.completeLesson(lesson.id);
                            setState(() => _confettiKey += 1);
                          },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = DishaStrings.of(widget.appState.language);
    final lessons = strings.lessons.where((lesson) {
      switch (_filter) {
        case _LearnFilter.all:
          return true;
        case _LearnFilter.paths:
          return lesson.category == 'paths';
        case _LearnFilter.skills:
          return lesson.category == 'skills';
        case _LearnFilter.done:
          return widget.appState.isLessonDone(lesson.id);
      }
    }).toList();

    return Scaffold(
      backgroundColor: DishaColors.lightBackground,
      body: Stack(
        children: [
          SafeArea(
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
                  strings.learnTitle,
                  style: DishaTypography.h1.copyWith(
                    color: DishaColors.textOnLight,
                  ),
                ),
                const SizedBox(height: DishaSpacing.xxs),
                Text(
                  strings.learnSubtitle,
                  style: DishaTypography.body.copyWith(
                    color: DishaColors.mutedOnLight,
                  ),
                ),
                const SizedBox(height: DishaSpacing.md),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChipButton(
                        label: strings.learnFilterAll,
                        selected: _filter == _LearnFilter.all,
                        onTap: () => setState(() => _filter = _LearnFilter.all),
                      ),
                      const SizedBox(width: DishaSpacing.xs),
                      _FilterChipButton(
                        label: strings.learnFilterPaths,
                        selected: _filter == _LearnFilter.paths,
                        onTap: () =>
                            setState(() => _filter = _LearnFilter.paths),
                      ),
                      const SizedBox(width: DishaSpacing.xs),
                      _FilterChipButton(
                        label: strings.learnFilterSkills,
                        selected: _filter == _LearnFilter.skills,
                        onTap: () =>
                            setState(() => _filter = _LearnFilter.skills),
                      ),
                      const SizedBox(width: DishaSpacing.xs),
                      _FilterChipButton(
                        label: strings.learnFilterDone,
                        selected: _filter == _LearnFilter.done,
                        onTap: () =>
                            setState(() => _filter = _LearnFilter.done),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DishaSpacing.md),
                if (lessons.isEmpty)
                  DishaEmptyStateCard(
                    title: strings.learnEmptyTitle,
                    message: strings.learnEmptyMessage,
                    actionLabel: strings.learnShowAllBtn,
                    onAction: () => setState(() => _filter = _LearnFilter.all),
                    icon: Icons.menu_book_rounded,
                  )
                else
                  for (int i = 0; i < lessons.length; i++) ...[
                    DishaScrollReveal(
                      revealImmediately: true,
                      staggerIndex: i,
                      child: _LessonCard(
                        lesson: lessons[i],
                        isDone: widget.appState.isLessonDone(lessons[i].id),
                        durationLabel: strings.learnDurationChip,
                        xpLabel: strings.xpRewardChip,
                        doneLabel: strings.learnCompletedChip,
                        onTap: () => _openLessonSheet(
                          context,
                          strings,
                          lessons[i],
                          widget.appState.isLessonDone(lessons[i].id),
                        ),
                      ),
                    ),
                    const SizedBox(height: DishaSpacing.sm),
                  ],
              ],
            ),
          ),
          Positioned.fill(
            child: DishaConfettiOverlay(triggerKey: _confettiKey),
          ),
        ],
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: DishaRadius.pillBorder,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: DishaSpacing.minTouchTarget,
            minWidth: DishaSpacing.minTouchTarget,
          ),
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: DishaSpacing.md,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: selected ? DishaColors.mint : DishaColors.cardLight,
                borderRadius: DishaRadius.pillBorder,
                border: Border.all(
                  color: selected
                      ? DishaColors.growthGreen
                      : DishaColors.borderLight,
                  width: selected ? 2 : 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (selected) ...[
                    const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: DishaColors.deepForest,
                    ),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    label,
                    style: DishaTypography.label.copyWith(
                      color: DishaColors.textOnLight,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LessonCard extends StatefulWidget {
  const _LessonCard({
    required this.lesson,
    required this.isDone,
    required this.durationLabel,
    required this.xpLabel,
    required this.doneLabel,
    required this.onTap,
  });

  final LessonCopy lesson;
  final bool isDone;
  final String durationLabel;
  final String xpLabel;
  final String doneLabel;
  final VoidCallback onTap;

  @override
  State<_LessonCard> createState() => _LessonCardState();
}

class _LessonCardState extends State<_LessonCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);
    final scale = (_isPressed && animate) ? DishaMotion.pressedScale : 1.0;

    return AnimatedScale(
      scale: scale,
      duration: animate ? DishaMotion.tapScale : Duration.zero,
      curve: Curves.easeOutCubic,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(DishaSpacing.md),
          decoration: DishaSurfaces.lightCard(),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color:
                      widget.isDone ? DishaColors.mint : DishaColors.softPeach,
                  borderRadius: DishaRadius.buttonBorder,
                ),
                alignment: Alignment.center,
                child: Text(
                  widget.lesson.emoji,
                  style: const TextStyle(fontSize: 24),
                ),
              ),
              const SizedBox(width: DishaSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.lesson.title,
                      maxLines: 2,
                      softWrap: true,
                      style: DishaTypography.h2.copyWith(
                        fontSize: 19,
                        color: DishaColors.textOnLight,
                      ),
                    ),
                    const SizedBox(height: DishaSpacing.xxs),
                    Text(
                      widget.lesson.summary,
                      style: DishaTypography.body.copyWith(
                        fontSize: 16,
                        color: DishaColors.mutedOnLight,
                      ),
                    ),
                    const SizedBox(height: DishaSpacing.sm),
                    Wrap(
                      spacing: DishaSpacing.xs,
                      runSpacing: DishaSpacing.xs,
                      children: [
                        _MetaChip(
                          icon: Icons.schedule_rounded,
                          label: widget.durationLabel,
                          background: DishaColors.lightBackground,
                          foreground: DishaColors.mutedOnLight,
                        ),
                        _MetaChip(
                          icon: Icons.bolt_rounded,
                          label: widget.xpLabel,
                          background: DishaColors.softPeach,
                          foreground: DishaColors.textOnLight,
                        ),
                        if (widget.isDone)
                          _MetaChip(
                            icon: Icons.check_circle_rounded,
                            label: widget.doneLabel,
                            background: DishaColors.mint,
                            foreground: DishaColors.deepForest,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: DishaSpacing.xs,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: DishaRadius.pillBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: foreground),
          const SizedBox(width: 4),
          Text(
            label,
            style: DishaTypography.label.copyWith(
              fontSize: 12.5,
              color: foreground,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
