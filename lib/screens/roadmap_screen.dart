import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../state/disha_app_state.dart';
import '../theme/disha_theme.dart';
import '../widgets/disha_button.dart';
import '../widgets/disha_career_details.dart';
import '../widgets/disha_confetti_overlay.dart';
import '../widgets/disha_option_card.dart';
import '../widgets/disha_progress_bar.dart';

/// Winding zigzag career roadmap with 72px status circles and a self-drawing
/// CustomPainter path line.
class RoadmapScreen extends StatefulWidget {
  const RoadmapScreen({
    super.key,
    required this.appState,
  });

  final DishaAppState appState;

  @override
  State<RoadmapScreen> createState() => _RoadmapScreenState();
}

class _RoadmapScreenState extends State<RoadmapScreen>
    with TickerProviderStateMixin {
  late final AnimationController _pathDrawController;
  late final AnimationController _pulseController;

  final GlobalKey _stackKey = GlobalKey();
  final List<GlobalKey> _nodeKeys = List.generate(6, (_) => GlobalKey());
  List<Offset> _nodeCenters = const [];
  int _confettiKey = 0;

  @override
  void initState() {
    super.initState();
    _pathDrawController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureNodeCenters());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (DishaMotion.shouldAnimate(context)) {
      if (_pathDrawController.status == AnimationStatus.dismissed) {
        _pathDrawController.forward();
      }
      if (!_pulseController.isAnimating) {
        _pulseController.repeat(reverse: true);
      }
    } else {
      _pathDrawController.value = 1;
      _pulseController.stop();
      _pulseController.value = 0.5;
    }
  }

  void _measureNodeCenters() {
    if (!mounted) return;
    final stackObj = _stackKey.currentContext?.findRenderObject();
    if (stackObj is! RenderBox || !stackObj.hasSize || !stackObj.attached) {
      return;
    }

    final centers = <Offset>[];
    for (final key in _nodeKeys) {
      final nodeObj = key.currentContext?.findRenderObject();
      if (nodeObj is RenderBox && nodeObj.hasSize && nodeObj.attached) {
        final globalCenter = nodeObj.localToGlobal(
          Offset(nodeObj.size.width / 2, nodeObj.size.height / 2),
        );
        centers.add(stackObj.globalToLocal(globalCenter));
      }
    }

    if (centers.length == _nodeKeys.length &&
        !_listEquals(_nodeCenters, centers)) {
      setState(() => _nodeCenters = centers);
    }
  }

  bool _listEquals(List<Offset> a, List<Offset> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if ((a[i] - b[i]).distance > 1.0) return false;
    }
    return true;
  }

  void _selectTrack(int index) {
    if (widget.appState.activeTrackIndex == index) return;
    widget.appState.selectCareerTrack(index);
    if (DishaMotion.shouldAnimate(context)) {
      _pathDrawController.forward(from: 0);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureNodeCenters());
  }

  void _openStepSheet(
    BuildContext context,
    DishaStrings strings,
    int index,
    RoadmapStepCopy step,
    _StepStatus status,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: DishaColors.cardLight,
      shape: RoundedRectangleBorder(borderRadius: DishaRadius.bottomSheetBorder),
      builder: (_) => _RoadmapStepSheet(
        strings: strings,
        step: step,
        status: status,
        onComplete: () {
          widget.appState.completeRoadmapStep(index);
          setState(() => _confettiKey += 1);
        },
      ),
    );
  }

  @override
  void dispose() {
    _pathDrawController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = DishaStrings.of(widget.appState.language);
    final trackIndex = widget.appState.activeTrackIndex;
    final activeTrack = strings.careerTracks[trackIndex];
    final doneCount = widget.appState.roadmapDoneCount;
    final steps = strings.roadmapStepsFor(trackIndex);
    final topSafe = MediaQuery.paddingOf(context).top;

    // Schedule re-measure if language or text scale changes card heights.
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureNodeCenters());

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
                    topSafe + DishaSpacing.md,
                    DishaSpacing.screenPadding,
                    DishaSpacing.lg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        strings.roadmapTitle,
                        style: DishaTypography.h1.copyWith(
                          color: DishaColors.textOnDark,
                        ),
                      ),
                      const SizedBox(height: DishaSpacing.xxs),
                      Text(
                        '${activeTrack.emoji} ${activeTrack.title}',
                        style: DishaTypography.body.copyWith(
                          color: DishaColors.mint,
                        ),
                      ),
                      const SizedBox(height: DishaSpacing.sm),
                      SingleChildScrollView(
                        key: const Key('roadmap-track-switcher'),
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        child: Row(
                          children: List.generate(
                            strings.careerTracks.length,
                            (index) {
                              final track = strings.careerTracks[index];
                              final isSelected = index == trackIndex;
                              return Padding(
                                padding: EdgeInsets.only(
                                  right: index < strings.careerTracks.length - 1
                                      ? DishaSpacing.xs
                                      : 0,
                                ),
                                child: Semantics(
                                  button: true,
                                  selected: isSelected,
                                  label: track.title,
                                  child: InkWell(
                                    onTap: () => _selectTrack(index),
                                    borderRadius: DishaRadius.pillBorder,
                                    child: Container(
                                      constraints: const BoxConstraints(
                                        minWidth: DishaSpacing.minTouchTarget,
                                        minHeight: DishaSpacing.minTouchTarget,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: DishaSpacing.sm,
                                        vertical: DishaSpacing.xs,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? DishaColors.mint
                                            : DishaColors.deepForest,
                                        borderRadius: DishaRadius.pillBorder,
                                        border: Border.all(
                                          color: isSelected
                                              ? DishaColors.sunriseOrange
                                              : DishaColors.borderDark,
                                          width: isSelected ? 2 : 1,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            track.emoji,
                                            style: const TextStyle(fontSize: 18),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            track.title,
                                            style: DishaTypography.label.copyWith(
                                              color: isSelected
                                                  ? DishaColors.textOnLight
                                                  : DishaColors.textOnDark,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          if (isSelected) ...[
                                            const SizedBox(width: 6),
                                            const Icon(
                                              Icons.check_circle_rounded,
                                              size: 16,
                                              color: DishaColors.growthGreen,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: DishaSpacing.md),
                      Container(
                        padding: const EdgeInsets.all(DishaSpacing.md),
                        decoration: DishaSurfaces.darkCard(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              strings.roadmapProgressTemplate(
                                doneCount,
                                steps.length,
                              ),
                              style: DishaTypography.label.copyWith(
                                color: DishaColors.textOnDark,
                              ),
                            ),
                            const SizedBox(height: DishaSpacing.xs),
                            DishaProgressBar(
                              progress: doneCount / steps.length,
                              trackColor: DishaColors.deepForest,
                              semanticsLabel: strings.roadmapProgressTemplate(
                                doneCount,
                                steps.length,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    DishaSpacing.screenPadding,
                    DishaSpacing.lg,
                    DishaSpacing.screenPadding,
                    0,
                  ),
                  child: DishaCareerOverviewCard(
                    strings: strings,
                    track: activeTrack,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    DishaSpacing.screenPadding,
                    DishaSpacing.lg,
                    DishaSpacing.screenPadding,
                    DishaSpacing.xl,
                  ),
                  child: Stack(
                    key: _stackKey,
                    children: [
                      Positioned.fill(
                        child: IgnorePointer(
                          child: AnimatedBuilder(
                            animation: _pathDrawController,
                            builder: (context, _) {
                              return CustomPaint(
                                painter: _WindingPathPainter(
                                  centers: _nodeCenters,
                                  doneCount: doneCount,
                                  drawProgress: Curves.easeOutCubic.transform(
                                    _pathDrawController.value,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Column(
                        children: List.generate(steps.length, (index) {
                          final step = steps[index];
                          final status = index < doneCount
                              ? _StepStatus.done
                              : (index == doneCount
                                  ? _StepStatus.current
                                  : _StepStatus.locked);
                          final circleOnLeft = index.isEven;

                          final circleNode = _RoadmapCircleNode(
                            nodeKey: _nodeKeys[index],
                            status: status,
                            pulseAnimation: _pulseController,
                            onTap: () => _openStepSheet(
                              context,
                              strings,
                              index,
                              step,
                              status,
                            ),
                          );

                          final infoCard = Expanded(
                            child: InkWell(
                              onTap: () => _openStepSheet(
                                context,
                                strings,
                                index,
                                step,
                                status,
                              ),
                              borderRadius: DishaRadius.cardBorder,
                              child: Container(
                                padding: const EdgeInsets.all(DishaSpacing.md),
                                decoration: DishaSurfaces.lightCard(
                                  borderColor: status == _StepStatus.current
                                      ? DishaColors.sunriseOrange
                                      : null,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: _StatusChip(
                                            status: status,
                                            strings: strings,
                                          ),
                                        ),
                                        const SizedBox(width: DishaSpacing.xs),
                                        Text(
                                          step.xpLabel,
                                          style: DishaTypography.label.copyWith(
                                            color: DishaColors.mutedOnLight,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: DishaSpacing.xs),
                                    Text(
                                      step.title,
                                      maxLines: 2,
                                      softWrap: true,
                                      style: DishaTypography.h2.copyWith(
                                        fontSize: 19,
                                        color: status == _StepStatus.locked
                                            ? DishaColors.mutedOnLight
                                            : DishaColors.textOnLight,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );

                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: index < steps.length - 1
                                  ? DishaSpacing.lg
                                  : 0,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: circleOnLeft
                                  ? [
                                      circleNode,
                                      const SizedBox(width: DishaSpacing.md),
                                      infoCard,
                                    ]
                                  : [
                                      infoCard,
                                      const SizedBox(width: DishaSpacing.md),
                                      circleNode,
                                    ],
                            ),
                          );
                        }),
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

enum _StepStatus { done, current, locked }

class _RoadmapCircleNode extends StatelessWidget {
  const _RoadmapCircleNode({
    required this.nodeKey,
    required this.status,
    required this.pulseAnimation,
    required this.onTap,
  });

  final GlobalKey nodeKey;
  final _StepStatus status;
  final Animation<double> pulseAnimation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);
    final Color fillColor;
    final IconData icon;
    final Color iconColor;

    switch (status) {
      case _StepStatus.done:
        fillColor = DishaColors.growthGreen;
        icon = Icons.check_rounded;
        iconColor = DishaColors.textOnDark;
      case _StepStatus.current:
        fillColor = DishaColors.sunriseOrange;
        icon = Icons.explore_rounded;
        iconColor = DishaColors.textOnLight;
      case _StepStatus.locked:
        fillColor = DishaColors.locked;
        icon = Icons.lock_rounded;
        iconColor = DishaColors.textOnLight;
    }

    return Semantics(
      button: true,
      label: status.name,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 72,
          height: 72,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (status == _StepStatus.current)
                AnimatedBuilder(
                  animation: pulseAnimation,
                  builder: (context, _) {
                    final pulse = animate ? pulseAnimation.value : 0.5;
                    final scale = 1.0 + 0.16 * pulse;
                    return Transform.scale(
                      scale: scale,
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: DishaColors.sunriseOrange.withAlpha(
                            (64 * (1 - pulse * 0.4)).round(),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              Container(
                key: nodeKey,
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: fillColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: DishaColors.cardLight,
                    width: 4,
                  ),
                  boxShadow: DishaSurfaces.lightShadow,
                ),
                child: Icon(icon, color: iconColor, size: 30),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.status,
    required this.strings,
  });

  final _StepStatus status;
  final DishaStrings strings;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    final IconData icon;
    final String label;

    switch (status) {
      case _StepStatus.done:
        bg = DishaColors.mint;
        fg = DishaColors.deepForest;
        icon = Icons.check_circle_rounded;
        label = strings.roadmapDoneLabel;
      case _StepStatus.current:
        bg = DishaColors.softPeach;
        fg = DishaColors.textOnLight;
        icon = Icons.wb_sunny_rounded;
        label = strings.roadmapCurrentLabel;
      case _StepStatus.locked:
        bg = DishaColors.lightBackground;
        fg = DishaColors.mutedOnLight;
        icon = Icons.lock_outline_rounded;
        label = strings.roadmapLockedLabel;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: DishaSpacing.xs,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: DishaRadius.pillBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 2,
              softWrap: true,
              overflow: TextOverflow.ellipsis,
              style: DishaTypography.label.copyWith(
                fontSize: 12.5,
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WindingPathPainter extends CustomPainter {
  const _WindingPathPainter({
    required this.centers,
    required this.doneCount,
    required this.drawProgress,
  });

  final List<Offset> centers;
  final int doneCount;
  final double drawProgress;

  @override
  void paint(Canvas canvas, Size size) {
    if (centers.length < 2 || drawProgress <= 0) return;

    final fullPath = Path()..moveTo(centers.first.dx, centers.first.dy);
    for (int i = 0; i < centers.length - 1; i++) {
      final p0 = centers[i];
      final p1 = centers[i + 1];
      final midY = (p0.dy + p1.dy) / 2;
      fullPath.cubicTo(p0.dx, midY, p1.dx, midY, p1.dx, p1.dy);
    }

    final metrics = fullPath.computeMetrics().toList();
    if (metrics.isEmpty) return;
    final metric = metrics.first;
    final drawnPath = metric.extractPath(0, metric.length * drawProgress);

    // Base winding path track.
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..color = DishaColors.borderLight;
    canvas.drawPath(drawnPath, trackPaint);

    // Completed portion highlighted in Growth Green.
    final completedFraction =
        (doneCount / (centers.length - 1)).clamp(0.0, 1.0) * drawProgress;
    if (completedFraction > 0) {
      final completedPath = metric.extractPath(
        0,
        metric.length * completedFraction,
      );
      final activePaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round
        ..color = DishaColors.growthGreen;
      canvas.drawPath(completedPath, activePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _WindingPathPainter oldDelegate) {
    return oldDelegate.drawProgress != drawProgress ||
        oldDelegate.doneCount != doneCount ||
        oldDelegate.centers != centers;
  }
}

class _RoadmapStepSheet extends StatefulWidget {
  const _RoadmapStepSheet({
    required this.strings,
    required this.step,
    required this.status,
    required this.onComplete,
  });

  final DishaStrings strings;
  final RoadmapStepCopy step;
  final _StepStatus status;
  final VoidCallback onComplete;

  @override
  State<_RoadmapStepSheet> createState() => _RoadmapStepSheetState();
}

class _RoadmapStepSheetState extends State<_RoadmapStepSheet> {
  int? _selectedChoice;

  @override
  Widget build(BuildContext context) {
    final maxSheetHeight = MediaQuery.sizeOf(context).height * 0.85;
    final step = widget.step;
    final isCurrent = widget.status == _StepStatus.current;
    final isSolved = _selectedChoice == step.correctOptionIndex;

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
              _StatusChip(status: widget.status, strings: widget.strings),
              const SizedBox(height: DishaSpacing.sm),
              Text(
                step.title,
                style: DishaTypography.h1.copyWith(
                  color: DishaColors.textOnLight,
                ),
              ),
              const SizedBox(height: DishaSpacing.xs),
              Text(
                widget.status == _StepStatus.locked
                    ? widget.strings.roadmapSheetLockedMsg
                    : step.description,
                style: DishaTypography.body.copyWith(
                  color: DishaColors.mutedOnLight,
                ),
              ),
              if (isCurrent) ...[
                const SizedBox(height: DishaSpacing.md),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(DishaSpacing.md),
                  decoration: BoxDecoration(
                    color: DishaColors.lightBackground,
                    borderRadius: DishaRadius.cardBorder,
                    border: Border.all(color: DishaColors.borderLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.activityPrompt,
                        style: DishaTypography.button.copyWith(
                          fontSize: 16.5,
                          color: DishaColors.textOnLight,
                        ),
                      ),
                      const SizedBox(height: DishaSpacing.sm),
                      for (int i = 0; i < step.activityOptions.length; i++) ...[
                        DishaOptionCard(
                          compact: true,
                          label: step.activityOptions[i],
                          isSelected: _selectedChoice == i,
                          onTap: () => setState(() => _selectedChoice = i),
                        ),
                        if (i < step.activityOptions.length - 1)
                          const SizedBox(height: DishaSpacing.xs),
                      ],
                      if (_selectedChoice != null) ...[
                        const SizedBox(height: DishaSpacing.sm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: DishaSpacing.sm,
                            vertical: DishaSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: isSolved
                                ? DishaColors.mint
                                : DishaColors.softPeach,
                            borderRadius: DishaRadius.buttonBorder,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                isSolved
                                    ? Icons.check_circle_rounded
                                    : Icons.lightbulb_outline_rounded,
                                size: 18,
                                color: isSolved
                                    ? DishaColors.deepForest
                                    : DishaColors.textOnLight,
                              ),
                              const SizedBox(width: DishaSpacing.xs),
                              Expanded(
                                child: Text(
                                  isSolved
                                      ? widget.strings.roadmapActivitySuccess
                                      : widget.strings.roadmapActivityRetry,
                                  style: DishaTypography.label.copyWith(
                                    color: DishaColors.textOnLight,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
              const SizedBox(height: DishaSpacing.lg),
              if (isCurrent)
                DishaButton(
                  label: widget.strings.roadmapCompleteStepBtn,
                  variant: DishaButtonVariant.reward,
                  leadingIcon: Icons.bolt_rounded,
                  onPressed: isSolved
                      ? () {
                          Navigator.of(context).pop();
                          widget.onComplete();
                        }
                      : null,
                )
              else
                DishaButton(
                  label: widget.status == _StepStatus.done
                      ? widget.strings.roadmapDoneLabel
                      : widget.strings.roadmapLockedLabel,
                  onPressed: null,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
