import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../state/disha_app_state.dart';
import '../theme/disha_theme.dart';
import '../widgets/disha_bottom_bar.dart';
import '../widgets/disha_button.dart';
import '../widgets/disha_compass_graphic.dart';
import '../widgets/disha_confetti_overlay.dart';
import '../widgets/disha_floating_xp.dart';
import '../widgets/disha_progress_bar.dart';
import '../widgets/scroll_reveal.dart';
import 'ai_guide_screen.dart';
import 'learn_screen.dart';
import 'profile_screen.dart';
import 'quiz_screen.dart';
import 'roadmap_screen.dart';

/// Main Disha shell hosting the Sunrise Path Home screen and the 5-tab
/// navigation experience (Home, Quiz, Roadmap, Learn, Profile).
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.initialLanguage = DishaLanguage.en,
    this.appState,
  });

  final DishaLanguage initialLanguage;
  final DishaAppState? appState;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final ScrollController _scrollController;
  late final AnimationController _glowController;
  late final DishaAppState _appState;
  late final bool _ownsAppState;
  Timer? _storyTimer;

  int _navIndex = 0;
  double _scrollOffset = 0;

  int _xpTriggerKey = 0;
  int _confettiTriggerKey = 0;
  int _storyIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsAppState = widget.appState == null;
    _appState = widget.appState ??
        DishaAppState(initialLanguage: widget.initialLanguage);
    _scrollController = ScrollController()..addListener(_onScroll);
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final animate = DishaMotion.shouldAnimate(context);
    if (animate) {
      if (!_glowController.isAnimating) {
        _glowController.repeat(reverse: true);
      }
      _startStoryAutoSlide();
    } else {
      _glowController.stop();
      _glowController.value = 0.3;
      _storyTimer?.cancel();
      _storyTimer = null;
    }
  }

  void _startStoryAutoSlide() {
    _storyTimer?.cancel();
    _storyTimer = Timer.periodic(DishaMotion.storyAutoSlide, (_) {
      if (!mounted || _navIndex != 0) return;
      if (!DishaMotion.shouldAnimate(context)) return;
      setState(() {
        _storyIndex = (_storyIndex + 1) % 3;
      });
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final offset = _scrollController.offset;
    if ((offset - _scrollOffset).abs() > 2) {
      setState(() => _scrollOffset = offset);
    }
  }

  void _cycleLanguage() {
    _appState.cycleLanguage();
  }

  void _handleContinuePressed() {
    final strings = DishaStrings.of(_appState.language);
    _appState.awardXp(
      10,
      incrementStep: true,
      confetti: true,
      activityTitle: strings.activityContinuePath,
      activityKind: ActivityKind.step,
    );
    setState(() {
      _xpTriggerKey += 1;
      _confettiTriggerKey += 1;
    });
  }

  void _openAiGuide() {
    final animate = DishaMotion.shouldAnimate(context);
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration:
            animate ? DishaMotion.screenTransition : Duration.zero,
        reverseTransitionDuration:
            animate ? DishaMotion.screenTransition : Duration.zero,
        pageBuilder: (_, __, ___) => AiGuideScreen(appState: _appState),
        transitionsBuilder: (_, animation, __, child) {
          if (!animate) return child;
          final slide = Tween<Offset>(
            begin: const Offset(0.05, 0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          );
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(position: slide, child: child),
          );
        },
      ),
    );
  }

  void _selectStory(int index) {
    setState(() => _storyIndex = index);
    if (DishaMotion.shouldAnimate(context)) {
      _startStoryAutoSlide();
    }
  }

  @override
  void dispose() {
    _storyTimer?.cancel();
    _glowController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    if (_ownsAppState) {
      _appState.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);

    return AnimatedBuilder(
      animation: _appState,
      builder: (context, _) {
        final strings = DishaStrings.of(_appState.language);
        final topBarSolidness = ((_scrollOffset - 12) / 64).clamp(0.0, 1.0);

        final Widget activeTab;
        switch (_navIndex) {
          case 0:
            activeTab = KeyedSubtree(
              key: const ValueKey<int>(0),
              child: _buildHomeStoryScroll(context, strings),
            );
          case 1:
            activeTab = KeyedSubtree(
              key: const ValueKey<int>(1),
              child: QuizScreen(
                appState: _appState,
                onExploreRoadmap: () => setState(() => _navIndex = 2),
              ),
            );
          case 2:
            activeTab = KeyedSubtree(
              key: const ValueKey<int>(2),
              child: RoadmapScreen(appState: _appState),
            );
          case 3:
            activeTab = KeyedSubtree(
              key: const ValueKey<int>(3),
              child: LearnScreen(appState: _appState),
            );
          default:
            activeTab = KeyedSubtree(
              key: const ValueKey<int>(4),
              child: ProfileScreen(appState: _appState),
            );
        }

        return Scaffold(
          backgroundColor: _navIndex == 0
              ? DishaColors.deepForest
              : DishaColors.lightBackground,
          body: Stack(
            children: [
              AnimatedSwitcher(
                duration:
                    animate ? DishaMotion.screenTransition : Duration.zero,
                transitionBuilder: (child, animation) {
                  if (!animate) return child;
                  final slide = Tween<Offset>(
                    begin: const Offset(0.03, 0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  );
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(position: slide, child: child),
                  );
                },
                child: activeTab,
              ),
              if (_navIndex == 0)
                _StickyTopBar(
                  strings: strings,
                  language: _appState.language,
                  solidness: topBarSolidness,
                  onLanguageTap: _cycleLanguage,
                ),
              Positioned.fill(
                child: DishaConfettiOverlay(triggerKey: _confettiTriggerKey),
              ),
            ],
          ),
          bottomNavigationBar: DishaBottomBar(
            currentIndex: _navIndex,
            onTap: (index) => setState(() => _navIndex = index),
            strings: strings,
          ),
        );
      },
    );
  }

  Widget _buildHomeStoryScroll(BuildContext context, DishaStrings strings) {
    final topSafe = MediaQuery.paddingOf(context).top;
    final pathProgress = ((_appState.stepsDone - 9) / 8).clamp(0.25, 1.0);

    return CustomScrollView(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverToBoxAdapter(
          child: Stack(
            children: [
              Positioned.fill(
                child: RepaintBoundary(
                  child: AnimatedBuilder(
                    animation: _glowController,
                    builder: (context, _) {
                      return CustomPaint(
                        painter: _HeroGlowPainter(
                          phase: _glowController.value,
                        ),
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  DishaSpacing.screenPadding,
                  topSafe + 72,
                  DishaSpacing.screenPadding,
                  DishaSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroSection(
                      strings: strings,
                      userName: _appState.userName,
                      studentClass: _appState.studentClass,
                    ),
                    const SizedBox(height: DishaSpacing.lg),
                    _AsymmetricStatsGrid(
                      strings: strings,
                      totalXp: _appState.totalXp,
                      streakDays: _appState.streakDays,
                      stepsDone: _appState.stepsDone,
                      badgesCount: _appState.earnedBadgesCount,
                      scrollController: _scrollController,
                    ),
                    const SizedBox(height: DishaSpacing.xl),
                    DishaScrollWordStatement(
                      statement: strings.statementLine,
                      scrollController: _scrollController,
                    ),
                    const SizedBox(height: DishaSpacing.sm),
                  ],
                ),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            width: double.infinity,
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
                DishaScrollReveal(
                  scrollController: _scrollController,
                  child: _ContinuePathSection(
                    strings: strings,
                    progress: pathProgress,
                    xpTriggerKey: _xpTriggerKey,
                    onContinue: _handleContinuePressed,
                  ),
                ),
                const SizedBox(height: DishaSpacing.lg),
                DishaScrollReveal(
                  scrollController: _scrollController,
                  staggerIndex: 1,
                  child: _AskAiBannerCard(
                    strings: strings,
                    onTap: _openAiGuide,
                  ),
                ),
                const SizedBox(height: DishaSpacing.lg),
                DishaScrollReveal(
                  scrollController: _scrollController,
                  staggerIndex: 2,
                  child: _SuccessStoriesSection(
                    strings: strings,
                    activeIndex: _storyIndex,
                    onSelectStory: _selectStory,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SliverFillRemaining(
          hasScrollBody: false,
          child: ColoredBox(color: DishaColors.lightBackground),
        ),
      ],
    );
  }
}

class _StickyTopBar extends StatelessWidget {
  const _StickyTopBar({
    required this.strings,
    required this.language,
    required this.solidness,
    required this.onLanguageTap,
  });

  final DishaStrings strings;
  final DishaLanguage language;
  final double solidness;
  final VoidCallback onLanguageTap;

  @override
  Widget build(BuildContext context) {
    final topSafe = MediaQuery.paddingOf(context).top;
    final bgColor = DishaColors.deepForest.withAlpha((solidness * 255).round());
    final borderColor = Colors.white.withAlpha((solidness * 20).round());

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.fromLTRB(
          DishaSpacing.screenPadding,
          topSafe + DishaSpacing.xs,
          DishaSpacing.screenPadding,
          DishaSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          border: Border(
            bottom: BorderSide(color: borderColor, width: 1),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: DishaColors.forest,
                shape: BoxShape.circle,
                border: Border.all(color: DishaColors.borderDark, width: 1),
              ),
              child: const Icon(
                Icons.explore_rounded,
                size: 18,
                color: DishaColors.sunriseOrange,
              ),
            ),
            const SizedBox(width: DishaSpacing.xs),
            Expanded(
              child: Text(
                strings.brandName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: DishaTypography.h2.copyWith(
                  color: DishaColors.textOnDark,
                ),
              ),
            ),
            Semantics(
              button: true,
              label: 'Switch language (${language.nativeName})',
              child: InkWell(
                onTap: onLanguageTap,
                borderRadius: DishaRadius.pillBorder,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: DishaSpacing.minTouchTarget,
                    minHeight: DishaSpacing.minTouchTarget,
                  ),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: DishaSpacing.sm,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: DishaColors.forest,
                        borderRadius: DishaRadius.pillBorder,
                        border: Border.all(
                          color: DishaColors.borderDark,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.translate_rounded,
                            size: 16,
                            color: DishaColors.mint,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            language.nativeName,
                            style: DishaTypography.label.copyWith(
                              color: DishaColors.textOnDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.strings,
    required this.userName,
    required this.studentClass,
  });

  final DishaStrings strings;
  final String userName;
  final int studentClass;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.greetingFor(userName),
                    maxLines: 2,
                    softWrap: true,
                    style: DishaTypography.body.copyWith(
                      color: DishaColors.mutedOnDark,
                    ),
                  ),
                  const SizedBox(height: DishaSpacing.xs),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: DishaSpacing.sm,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: DishaColors.forest,
                      borderRadius: DishaRadius.pillBorder,
                      border: Border.all(
                        color: DishaColors.borderDark,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.school_outlined,
                          size: 15,
                          color: DishaColors.softPeach,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            strings.classExploringTemplate(studentClass),
                            maxLines: 2,
                            softWrap: true,
                            style: DishaTypography.label.copyWith(
                              color: DishaColors.textOnDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: DishaSpacing.sm),
            const DishaCompassGraphic(size: 96),
          ],
        ),
        const SizedBox(height: DishaSpacing.md),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) =>
              DishaColors.highlightGradient.createShader(bounds),
          child: Text(
            strings.heroHeadline,
            maxLines: 3,
            softWrap: true,
            style: DishaTypography.display.copyWith(
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: DishaSpacing.xs),
        Text(
          strings.heroSubcopy,
          style: DishaTypography.body.copyWith(
            color: DishaColors.mutedOnDark,
          ),
        ),
      ],
    );
  }
}

class _AsymmetricStatsGrid extends StatelessWidget {
  const _AsymmetricStatsGrid({
    required this.strings,
    required this.totalXp,
    required this.streakDays,
    required this.stepsDone,
    required this.badgesCount,
    required this.scrollController,
  });

  final DishaStrings strings;
  final int totalXp;
  final int streakDays;
  final int stepsDone;
  final int badgesCount;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Tall peach hero stat card (Total XP).
              Expanded(
                flex: 5,
                child: DishaScrollReveal(
                  scrollController: scrollController,
                  revealImmediately: true,
                  staggerIndex: 0,
                  child: Container(
                    padding: const EdgeInsets.all(DishaSpacing.md),
                    decoration: BoxDecoration(
                      color: DishaColors.softPeach,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [DishaColors.softPeach, DishaColors.mint],
                      ),
                      borderRadius: DishaRadius.cardBorder,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: const BoxDecoration(
                                color: DishaColors.sunriseOrange,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.wb_sunny_rounded,
                                size: 18,
                                color: DishaColors.textOnLight,
                              ),
                            ),
                            const SizedBox(width: DishaSpacing.xs),
                            Expanded(
                              child: Text(
                                strings.totalXpLabel,
                                maxLines: 2,
                                softWrap: true,
                                style: DishaTypography.label.copyWith(
                                  color: DishaColors.textOnLight,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: DishaSpacing.md),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: DishaCountUpNumber(
                            target: totalXp,
                            formatThousands: true,
                            style: DishaTypography.bigNumber.copyWith(
                              color: DishaColors.textOnLight,
                            ),
                          ),
                        ),
                        const SizedBox(height: DishaSpacing.sm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: DishaSpacing.xs,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: DishaColors.cardLight.withAlpha(190),
                            borderRadius: DishaRadius.pillBorder,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.trending_up_rounded,
                                size: 14,
                                color: DishaColors.growthGreen,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  strings.xpBadgeLabel,
                                  maxLines: 2,
                                  softWrap: true,
                                  style: DishaTypography.label.copyWith(
                                    fontSize: 12.5,
                                    color: DishaColors.textOnLight,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: DishaSpacing.sm),
              // Two small dark cards stacked beside the tall peach card.
              Expanded(
                flex: 6,
                child: Column(
                  children: [
                    Expanded(
                      child: DishaScrollReveal(
                        scrollController: scrollController,
                        revealImmediately: true,
                        staggerIndex: 1,
                        child: _SmallDarkStatCard(
                          icon: Icons.check_circle_rounded,
                          iconColor: DishaColors.mint,
                          value: stepsDone,
                          label: strings.stepsDoneLabel,
                        ),
                      ),
                    ),
                    const SizedBox(height: DishaSpacing.sm),
                    Expanded(
                      child: DishaScrollReveal(
                        scrollController: scrollController,
                        revealImmediately: true,
                        staggerIndex: 2,
                        child: _SmallDarkStatCard(
                          icon: Icons.workspace_premium_rounded,
                          iconColor: DishaColors.softPeach,
                          value: badgesCount,
                          label: strings.badgesLabel,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: DishaSpacing.sm),
        // Wide dark card (Streak).
        DishaScrollReveal(
          scrollController: scrollController,
          revealImmediately: true,
          staggerIndex: 3,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(DishaSpacing.md),
            decoration: DishaSurfaces.darkCard(),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: DishaColors.sunriseOrange,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.local_fire_department_rounded,
                    color: DishaColors.textOnLight,
                    size: 24,
                  ),
                ),
                const SizedBox(width: DishaSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: DishaSpacing.xs,
                        children: [
                          DishaCountUpNumber(
                            target: streakDays,
                            style: DishaTypography.h1.copyWith(
                              color: DishaColors.textOnDark,
                            ),
                          ),
                          Text(
                            strings.streakUnit,
                            maxLines: 2,
                            softWrap: true,
                            style: DishaTypography.body.copyWith(
                              color: DishaColors.textOnDark,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        strings.streakNote,
                        maxLines: 2,
                        softWrap: true,
                        style: DishaTypography.label.copyWith(
                          color: DishaColors.mutedOnDark,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.verified_rounded,
                  color: DishaColors.mint,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SmallDarkStatCard extends StatelessWidget {
  const _SmallDarkStatCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DishaSpacing.md),
      decoration: DishaSurfaces.darkCard(),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(width: DishaSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DishaCountUpNumber(
                  target: value,
                  style: DishaTypography.h1.copyWith(
                    color: DishaColors.textOnDark,
                  ),
                ),
                Text(
                  label,
                  maxLines: 2,
                  softWrap: true,
                  style: DishaTypography.label.copyWith(
                    color: DishaColors.mutedOnDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContinuePathSection extends StatelessWidget {
  const _ContinuePathSection({
    required this.strings,
    required this.progress,
    required this.xpTriggerKey,
    required this.onContinue,
  });

  final DishaStrings strings;
  final double progress;
  final int xpTriggerKey;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.continueSectionTitle,
          style: DishaTypography.h2.copyWith(color: DishaColors.textOnLight),
        ),
        const SizedBox(height: DishaSpacing.sm),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(DishaSpacing.md),
          decoration: DishaSurfaces.lightCard(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: DishaColors.mint,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.compass_calibration_rounded,
                      color: DishaColors.deepForest,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: DishaSpacing.sm),
                  Expanded(
                    child: Text(
                      strings.stepProgressLabel,
                      maxLines: 2,
                      softWrap: true,
                      style: DishaTypography.label.copyWith(
                        color: DishaColors.mutedOnLight,
                      ),
                    ),
                  ),
                  const SizedBox(width: DishaSpacing.xs),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: DishaSpacing.xs,
                      vertical: 4,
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
                          size: 14,
                          color: DishaColors.textOnLight,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          strings.xpRewardChip,
                          style: DishaTypography.label.copyWith(
                            color: DishaColors.textOnLight,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: DishaSpacing.md),
              Text(
                strings.continueCardTitle,
                maxLines: 2,
                softWrap: true,
                style: DishaTypography.h2.copyWith(
                  color: DishaColors.textOnLight,
                ),
              ),
              const SizedBox(height: DishaSpacing.xxs),
              Text(
                strings.continueCardSubtitle,
                style: DishaTypography.body.copyWith(
                  color: DishaColors.mutedOnLight,
                ),
              ),
              const SizedBox(height: DishaSpacing.md),
              DishaProgressBar(
                progress: progress,
                semanticsLabel: strings.stepProgressLabel,
              ),
              const SizedBox(height: DishaSpacing.md),
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  DishaButton(
                    label: strings.continueButton,
                    onPressed: onContinue,
                    trailingIcon: Icons.arrow_forward_rounded,
                  ),
                  Positioned(
                    top: -12,
                    right: DishaSpacing.md,
                    child: DishaFloatingXp(
                      triggerKey: xpTriggerKey,
                      label: strings.xpRewardChip,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SuccessStoriesSection extends StatelessWidget {
  const _SuccessStoriesSection({
    required this.strings,
    required this.activeIndex,
    required this.onSelectStory,
  });

  final DishaStrings strings;
  final int activeIndex;
  final ValueChanged<int> onSelectStory;

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);
    final stories = [
      _StoryItem(
        quote: strings.story1Quote,
        name: strings.story1Name,
        path: strings.story1Path,
        initials: 'P',
        badgeColor: DishaColors.mint,
      ),
      _StoryItem(
        quote: strings.story2Quote,
        name: strings.story2Name,
        path: strings.story2Path,
        initials: 'R',
        badgeColor: DishaColors.softPeach,
      ),
      _StoryItem(
        quote: strings.story3Quote,
        name: strings.story3Name,
        path: strings.story3Path,
        initials: 'A',
        badgeColor: DishaColors.mint,
      ),
    ];

    final current = stories[activeIndex % stories.length];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.storiesTitle,
          maxLines: 2,
          softWrap: true,
          style: DishaTypography.h2.copyWith(
            color: DishaColors.textOnLight,
          ),
        ),
        const SizedBox(height: DishaSpacing.sm),
        GestureDetector(
          onHorizontalDragEnd: (details) {
            final velocity = details.primaryVelocity ?? 0;
            if (velocity < -150) {
              onSelectStory((activeIndex + 1) % stories.length);
            } else if (velocity > 150) {
              onSelectStory((activeIndex - 1 + stories.length) % stories.length);
            }
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(DishaSpacing.md),
            decoration: DishaSurfaces.lightCard(),
            child: AnimatedSwitcher(
              duration: animate ? DishaMotion.screenTransition : Duration.zero,
              transitionBuilder: (child, animation) {
                if (!animate) return child;
                final slide = Tween<Offset>(
                  begin: const Offset(0.06, 0),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
                );
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(position: slide, child: child),
                );
              },
              child: Column(
                key: ValueKey<String>('${current.name}-$activeIndex'),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    current.quote,
                    style: DishaTypography.body.copyWith(
                      color: DishaColors.textOnLight,
                    ),
                  ),
                  const SizedBox(height: DishaSpacing.md),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: current.badgeColor,
                        child: Text(
                          current.initials,
                          style: DishaTypography.h2.copyWith(
                            fontSize: 18,
                            color: DishaColors.textOnLight,
                          ),
                        ),
                      ),
                      const SizedBox(width: DishaSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              current.name,
                              maxLines: 2,
                              softWrap: true,
                              style: DishaTypography.label.copyWith(
                                color: DishaColors.textOnLight,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.route_rounded,
                                  size: 14,
                                  color: DishaColors.growthGreen,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    current.path,
                                    maxLines: 2,
                                    softWrap: true,
                                    style: DishaTypography.label.copyWith(
                                      color: DishaColors.mutedOnLight,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: DishaSpacing.xs),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(stories.length, (index) {
            final isSelected = index == activeIndex;
            return Semantics(
              button: true,
              selected: isSelected,
              label: 'Story ${index + 1}',
              child: InkWell(
                onTap: () => onSelectStory(index),
                borderRadius: DishaRadius.pillBorder,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: DishaSpacing.minTouchTarget,
                    minHeight: DishaSpacing.minTouchTarget,
                  ),
                  child: Center(
                    child: AnimatedContainer(
                      duration: animate
                          ? const Duration(milliseconds: 220)
                          : Duration.zero,
                      width: isSelected ? 22 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? DishaColors.growthGreen
                            : DishaColors.locked,
                        borderRadius: DishaRadius.pillBorder,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _StoryItem {
  const _StoryItem({
    required this.quote,
    required this.name,
    required this.path,
    required this.initials,
    required this.badgeColor,
  });

  final String quote;
  final String name;
  final String path;
  final String initials;
  final Color badgeColor;
}

class _HeroGlowPainter extends CustomPainter {
  const _HeroGlowPainter({required this.phase});

  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final basePaint = Paint()
      ..shader = DishaColors.heroGradient.createShader(
        Offset.zero & size,
      );
    canvas.drawRect(Offset.zero & size, basePaint);

    // Slow-moving soft green radial glow in the upper right behind the compass.
    final cx = size.width * (0.72 + 0.08 * math.sin(phase * math.pi));
    final cy = size.height * (0.22 + 0.06 * math.cos(phase * math.pi));
    final glowRadius = size.width * 0.72;

    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          DishaColors.growthGreen.withAlpha(64),
          DishaColors.forest.withAlpha(0),
        ],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: glowRadius));

    canvas.drawCircle(Offset(cx, cy), glowRadius, glowPaint);
  }

  @override
  bool shouldRepaint(covariant _HeroGlowPainter oldDelegate) {
    return oldDelegate.phase != phase;
  }
}

class _AskAiBannerCard extends StatelessWidget {
  const _AskAiBannerCard({
    required this.strings,
    required this.onTap,
  });

  final DishaStrings strings;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DishaSpacing.md),
      decoration: BoxDecoration(
        gradient: DishaColors.heroGradient,
        borderRadius: DishaRadius.cardBorder,
        border: Border.all(color: DishaColors.borderDark, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: DishaColors.sunriseOrange,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: DishaColors.textOnLight,
                  size: 20,
                ),
              ),
              const SizedBox(width: DishaSpacing.sm),
              Expanded(
                child: Text(
                  strings.aiCardTitle,
                  maxLines: 2,
                  softWrap: true,
                  style: DishaTypography.h2.copyWith(
                    color: DishaColors.textOnDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: DishaSpacing.xs),
          Text(
            strings.aiCardSubtitle,
            style: DishaTypography.body.copyWith(
              color: DishaColors.mutedOnDark,
            ),
          ),
          const SizedBox(height: DishaSpacing.md),
          DishaButton(
            label: strings.aiCardButton,
            variant: DishaButtonVariant.reward,
            trailingIcon: Icons.chat_bubble_outline_rounded,
            onPressed: onTap,
          ),
        ],
      ),
    );
  }
}
