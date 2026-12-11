import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../state/disha_app_state.dart';
import '../theme/disha_theme.dart';
import '../widgets/disha_button.dart';
import '../widgets/disha_floating_xp.dart';
import '../widgets/disha_option_card.dart';
import '../widgets/disha_progress_bar.dart';
import 'result_screen.dart';

/// Light-surface 4-question career interest quiz with 2x2 picture option cards
/// and a top animated progress bar.
class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.appState,
    required this.onExploreRoadmap,
  });

  final DishaAppState appState;
  final VoidCallback onExploreRoadmap;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _questionIndex = 0;
  int _xpTriggerKey = 0;

  void _selectOption(int optionIndex) {
    widget.appState.setQuizAnswer(_questionIndex, optionIndex);
  }

  void _handleNext(int totalQuestions) {
    widget.appState.awardXp(10, incrementStep: false, confetti: false);
    setState(() => _xpTriggerKey += 1);

    if (_questionIndex < totalQuestions - 1) {
      setState(() => _questionIndex += 1);
      return;
    }

    // Completed quiz -> record activity and navigate with 250ms fade + slide.
    final strings = DishaStrings.of(widget.appState.language);
    final topMatch = widget.appState.computeCareerMatches(strings).first;
    final topCareer = strings.careerTracks[topMatch.trackIndex].title;
    widget.appState.awardXp(0, incrementStep: true, confetti: true);
    widget.appState.recordQuizCompleted(
      topCareer,
      trackIndex: topMatch.trackIndex,
    );
    final animate = DishaMotion.shouldAnimate(context);
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration:
            animate ? DishaMotion.screenTransition : Duration.zero,
        reverseTransitionDuration:
            animate ? DishaMotion.screenTransition : Duration.zero,
        pageBuilder: (context, animation, secondaryAnimation) {
          return ResultScreen(
            appState: widget.appState,
            onExploreRoadmap: widget.onExploreRoadmap,
            onRetakeQuiz: () {
              widget.appState.resetQuiz();
              if (mounted) {
                setState(() => _questionIndex = 0);
              }
            },
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = DishaStrings.of(widget.appState.language);
    final questions = strings.quizQuestionsFor(widget.appState.quizAnswers[0]);
    final current = questions[_questionIndex];
    final selectedOption = widget.appState.quizAnswers[_questionIndex];
    final progress = (_questionIndex + 1) / questions.length;
    final animate = DishaMotion.shouldAnimate(context);
    final isLast = _questionIndex == questions.length - 1;

    return Scaffold(
      backgroundColor: DishaColors.lightBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DishaSpacing.screenPadding,
            vertical: DishaSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar with optional back arrow + question counter + progress bar.
              Row(
                children: [
                  if (_questionIndex > 0) ...[
                    Semantics(
                      button: true,
                      label: 'Previous question',
                      child: InkWell(
                        onTap: () => setState(() => _questionIndex -= 1),
                        borderRadius: DishaRadius.pillBorder,
                        child: Container(
                          width: DishaSpacing.minTouchTarget,
                          height: DishaSpacing.minTouchTarget,
                          decoration: BoxDecoration(
                            color: DishaColors.cardLight,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: DishaColors.borderLight,
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.arrow_back_rounded,
                            color: DishaColors.textOnLight,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: DishaSpacing.sm),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings.quizTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DishaTypography.label.copyWith(
                            color: DishaColors.mutedOnLight,
                          ),
                        ),
                        Text(
                          strings.quizStepTemplate(
                            _questionIndex + 1,
                            questions.length,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DishaTypography.h2.copyWith(
                            color: DishaColors.textOnLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: DishaSpacing.sm),
              DishaProgressBar(
                progress: progress,
                trackColor: DishaColors.borderLight,
                semanticsLabel: strings.quizStepTemplate(
                  _questionIndex + 1,
                  questions.length,
                ),
              ),
              const SizedBox(height: DishaSpacing.lg),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: AnimatedSwitcher(
                    duration:
                        animate ? DishaMotion.screenTransition : Duration.zero,
                    transitionBuilder: (child, animation) {
                      if (!animate) return child;
                      final slide = Tween<Offset>(
                        begin: const Offset(0.05, 0),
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
                    child: Column(
                      key: ValueKey<String>(
                        '$_questionIndex-${current.question}',
                      ),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          current.question,
                          style: DishaTypography.h1.copyWith(
                            color: DishaColors.textOnLight,
                          ),
                        ),
                        const SizedBox(height: DishaSpacing.xs),
                        Text(
                          strings.quizHelper,
                          style: DishaTypography.body.copyWith(
                            color: DishaColors.mutedOnLight,
                          ),
                        ),
                        const SizedBox(height: DishaSpacing.lg),
                        // 2x2 Option Card grid using IntrinsicHeight rows.
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: DishaOptionCard(
                                  emoji: current.options[0].emoji,
                                  label: current.options[0].label,
                                  isSelected: selectedOption == 0,
                                  onTap: () => _selectOption(0),
                                ),
                              ),
                              const SizedBox(width: DishaSpacing.sm),
                              Expanded(
                                child: DishaOptionCard(
                                  emoji: current.options[1].emoji,
                                  label: current.options[1].label,
                                  isSelected: selectedOption == 1,
                                  onTap: () => _selectOption(1),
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
                                  emoji: current.options[2].emoji,
                                  label: current.options[2].label,
                                  isSelected: selectedOption == 2,
                                  onTap: () => _selectOption(2),
                                ),
                              ),
                              const SizedBox(width: DishaSpacing.sm),
                              Expanded(
                                child: DishaOptionCard(
                                  emoji: current.options[3].emoji,
                                  label: current.options[3].label,
                                  isSelected: selectedOption == 3,
                                  onTap: () => _selectOption(3),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: DishaSpacing.md),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: DishaSpacing.sm),
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  DishaButton(
                    label: isLast ? strings.quizFinish : strings.quizNext,
                    trailingIcon: isLast
                        ? Icons.auto_awesome_rounded
                        : Icons.arrow_forward_rounded,
                    onPressed: selectedOption == null
                        ? null
                        : () => _handleNext(questions.length),
                  ),
                  Positioned(
                    top: -12,
                    right: DishaSpacing.md,
                    child: DishaFloatingXp(
                      triggerKey: _xpTriggerKey,
                      label: strings.xpRewardChip,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
