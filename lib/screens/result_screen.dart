import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../state/disha_app_state.dart';
import '../theme/disha_theme.dart';
import '../widgets/disha_button.dart';
import '../widgets/disha_career_details.dart';
import '../widgets/disha_confetti_overlay.dart';
import '../widgets/disha_progress_bar.dart';
import '../widgets/scroll_reveal.dart';
import 'ai_guide_screen.dart';

/// Career match result screen with a dark hero card, counting-up match
/// percentage, and two smaller alternative path cards below.
class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.appState,
    required this.onExploreRoadmap,
    required this.onRetakeQuiz,
  });

  final DishaAppState appState;
  final VoidCallback onExploreRoadmap;
  final VoidCallback onRetakeQuiz;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  int _confettiKey = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _confettiKey = 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = DishaStrings.of(widget.appState.language);
    final matches = widget.appState.computeCareerMatches(strings);
    final top = matches[0];
    final topTrack = strings.careerTracks[top.trackIndex];
    final topSafe = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: DishaColors.lightBackground,
      body: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: DishaColors.heroGradient,
                  ),
                  padding: EdgeInsets.fromLTRB(
                    DishaSpacing.screenPadding,
                    topSafe + DishaSpacing.sm,
                    DishaSpacing.screenPadding,
                    DishaSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Semantics(
                            button: true,
                            label: 'Back',
                            child: InkWell(
                              onTap: () => Navigator.of(context).pop(),
                              borderRadius: DishaRadius.pillBorder,
                              child: Container(
                                width: DishaSpacing.minTouchTarget,
                                height: DishaSpacing.minTouchTarget,
                                decoration: BoxDecoration(
                                  color: DishaColors.forest,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: DishaColors.borderDark,
                                    width: 1,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.arrow_back_rounded,
                                  color: DishaColors.textOnDark,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: DishaSpacing.sm),
                          Expanded(
                            child: Text(
                              strings.resultEyebrow,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: DishaTypography.label.copyWith(
                                color: DishaColors.mutedOnDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: DishaSpacing.md),
                      Text(
                        strings.resultTitle,
                        style: DishaTypography.h1.copyWith(
                          color: DishaColors.textOnDark,
                        ),
                      ),
                      const SizedBox(height: DishaSpacing.md),
                      // Large hero card for the top career match.
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(DishaSpacing.lg),
                        decoration: DishaSurfaces.darkCard(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: DishaSpacing.sm,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: DishaColors.sunriseOrange,
                                      borderRadius: DishaRadius.pillBorder,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.auto_awesome_rounded,
                                          size: 16,
                                          color: DishaColors.textOnLight,
                                        ),
                                        const SizedBox(width: 6),
                                        Flexible(
                                          child: Text(
                                            strings.resultBestMatchTag,
                                            maxLines: 2,
                                            softWrap: true,
                                            overflow: TextOverflow.ellipsis,
                                            style:
                                                DishaTypography.label.copyWith(
                                              color: DishaColors.textOnLight,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: DishaSpacing.xs),
                                Text(
                                  topTrack.emoji,
                                  style: const TextStyle(fontSize: 34),
                                ),
                              ],
                            ),
                            const SizedBox(height: DishaSpacing.md),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                DishaCountUpNumber(
                                  target: top.percentage,
                                  style: DishaTypography.bigNumber.copyWith(
                                    color: DishaColors.softPeach,
                                  ),
                                ),
                                Text(
                                  '% ',
                                  style: DishaTypography.h1.copyWith(
                                    color: DishaColors.softPeach,
                                  ),
                                ),
                                Flexible(
                                  child: Text(
                                    strings.resultMatchLabel,
                                    style: DishaTypography.body.copyWith(
                                      color: DishaColors.mutedOnDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: DishaSpacing.xs),
                            ShaderMask(
                              blendMode: BlendMode.srcIn,
                              shaderCallback: (bounds) => DishaColors
                                  .highlightGradient
                                  .createShader(bounds),
                              child: Text(
                                topTrack.title,
                                style: DishaTypography.h1.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: DishaSpacing.xs),
                            Text(
                              topTrack.summary,
                              style: DishaTypography.body.copyWith(
                                color: DishaColors.mutedOnDark,
                              ),
                            ),
                            const SizedBox(height: DishaSpacing.md),
                            Wrap(
                              spacing: DishaSpacing.xs,
                              runSpacing: DishaSpacing.xs,
                              children: topTrack.tags.map((tag) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: DishaSpacing.sm,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: DishaColors.deepForest,
                                    borderRadius: DishaRadius.pillBorder,
                                    border: Border.all(
                                      color: DishaColors.borderDark,
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    tag,
                                    style: DishaTypography.label.copyWith(
                                      color: DishaColors.mint,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: DishaSpacing.md),
                            DishaCareerMetaLines(
                              strings: strings,
                              track: topTrack,
                              onDarkSurface: true,
                            ),
                            if (topTrack.specializations.isNotEmpty) ...[
                              const SizedBox(height: DishaSpacing.md),
                              Text(
                                '${strings.exploreFieldsTitle} · ${strings.tapFieldHint}',
                                style: DishaTypography.label.copyWith(
                                  color: DishaColors.softPeach,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: DishaSpacing.xs),
                              DishaSpecializationChips(
                                strings: strings,
                                track: topTrack,
                                onDarkSurface: true,
                              ),
                              const SizedBox(height: DishaSpacing.sm),
                            ],
                            DishaCareerDetailsButton(
                              strings: strings,
                              track: topTrack,
                              onDarkSurface: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  width: double.infinity,
                  transform: Matrix4.translationValues(0, -18, 0),
                  decoration: const BoxDecoration(
                    color: DishaColors.lightBackground,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(DishaRadius.bottomSheet),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(
                    DishaSpacing.screenPadding,
                    DishaSpacing.lg,
                    DishaSpacing.screenPadding,
                    DishaSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        strings.resultOtherPaths,
                        style: DishaTypography.h2.copyWith(
                          color: DishaColors.textOnLight,
                        ),
                      ),
                      const SizedBox(height: DishaSpacing.sm),
                      for (int i = 1; i < matches.length && i <= 2; i++) ...[
                        DishaScrollReveal(
                          revealImmediately: true,
                          staggerIndex: i,
                          child: _AlternativeMatchCard(
                            strings: strings,
                            track: strings.careerTracks[matches[i].trackIndex],
                            percentage: matches[i].percentage,
                            matchLabel: strings.resultMatchLabel,
                            onTap: () {
                              widget.appState.selectCareerTrack(
                                matches[i].trackIndex,
                              );
                              Navigator.of(context).pop();
                              widget.onExploreRoadmap();
                            },
                          ),
                        ),
                        const SizedBox(height: DishaSpacing.sm),
                      ],
                      const SizedBox(height: DishaSpacing.md),
                      DishaButton(
                        label: strings.resultExploreRoadmap,
                        trailingIcon: Icons.route_rounded,
                        onPressed: () {
                          widget.appState.selectCareerTrack(top.trackIndex);
                          Navigator.of(context).pop();
                          widget.onExploreRoadmap();
                        },
                      ),
                      const SizedBox(height: DishaSpacing.sm),
                      DishaButton(
                        label: strings.resultRetakeQuiz,
                        variant: DishaButtonVariant.reward,
                        leadingIcon: Icons.refresh_rounded,
                        onPressed: () {
                          Navigator.of(context).pop();
                          widget.onRetakeQuiz();
                        },
                      ),
                      const SizedBox(height: DishaSpacing.sm),
                      Semantics(
                        button: true,
                        label: strings.aiAskAboutPath,
                        child: InkWell(
                          onTap: () {
                            final animate = DishaMotion.shouldAnimate(context);
                            Navigator.of(context).push(
                              PageRouteBuilder<void>(
                                transitionDuration: animate
                                    ? DishaMotion.screenTransition
                                    : Duration.zero,
                                reverseTransitionDuration: animate
                                    ? DishaMotion.screenTransition
                                    : Duration.zero,
                                pageBuilder: (_, __, ___) => AiGuideScreen(
                                  appState: widget.appState,
                                  initialPrompt: strings.aiQuickPrompts[1],
                                ),
                                transitionsBuilder: (_, animation, __, child) {
                                  if (!animate) return child;
                                  return FadeTransition(
                                    opacity: animation,
                                    child: child,
                                  );
                                },
                              ),
                            );
                          },
                          borderRadius: DishaRadius.buttonBorder,
                          child: Container(
                            constraints: const BoxConstraints(
                              minHeight: DishaSpacing.mainButtonHeight,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: DishaSpacing.md,
                              vertical: DishaSpacing.sm,
                            ),
                            decoration: DishaSurfaces.lightCard(
                              color: DishaColors.mint,
                              borderColor: DishaColors.growthGreen,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.auto_awesome_rounded,
                                  color: DishaColors.deepForest,
                                  size: 20,
                                ),
                                const SizedBox(width: DishaSpacing.xs),
                                Flexible(
                                  child: Text(
                                    strings.aiAskAboutPath,
                                    maxLines: 2,
                                    softWrap: true,
                                    textAlign: TextAlign.center,
                                    style: DishaTypography.button.copyWith(
                                      color: DishaColors.textOnLight,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned.fill(
            child: DishaConfettiOverlay(triggerKey: _confettiKey),
          ),
        ],
      ),
    );
  }
}

class _AlternativeMatchCard extends StatelessWidget {
  const _AlternativeMatchCard({
    required this.strings,
    required this.track,
    required this.percentage,
    required this.matchLabel,
    required this.onTap,
  });

  final DishaStrings strings;
  final CareerTrackCopy track;
  final int percentage;
  final String matchLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: DishaRadius.cardBorder,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(DishaSpacing.md),
        decoration: DishaSurfaces.lightCard(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: DishaColors.mint,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  track.emoji,
                  style: const TextStyle(fontSize: 22),
                ),
              ),
              const SizedBox(width: DishaSpacing.sm),
              Expanded(
                child: Text(
                  track.title,
                  maxLines: 2,
                  softWrap: true,
                  style: DishaTypography.h2.copyWith(
                    color: DishaColors.textOnLight,
                  ),
                ),
              ),
              const SizedBox(width: DishaSpacing.xs),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  DishaCountUpNumber(
                    target: percentage,
                    style: DishaTypography.h1.copyWith(
                      color: DishaColors.growthGreen,
                    ),
                  ),
                  Text(
                    '%',
                    style: DishaTypography.label.copyWith(
                      color: DishaColors.growthGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: DishaSpacing.xs),
          Text(
            track.summary,
            style: DishaTypography.body.copyWith(
              color: DishaColors.mutedOnLight,
            ),
          ),
          const SizedBox(height: DishaSpacing.sm),
          DishaProgressBar(
            progress: percentage / 100,
            semanticsLabel: '${track.title} $percentage% $matchLabel',
          ),
          const SizedBox(height: DishaSpacing.sm),
          DishaCareerMetaLines(strings: strings, track: track),
          const SizedBox(height: DishaSpacing.xs),
          DishaCareerDetailsButton(
            strings: strings,
            track: track,
            semanticsPrefix: track.title,
          ),
        ],
      ),
      ),
    );
  }
}
