import 'package:flutter/material.dart';

import '../theme/disha_theme.dart';

/// Counts up once to [target] using [DishaMotion.countUp], or shows [target]
/// immediately when reduced motion is active.
class DishaCountUpNumber extends StatefulWidget {
  const DishaCountUpNumber({
    super.key,
    required this.target,
    required this.style,
    this.formatThousands = false,
  });

  final int target;
  final TextStyle style;
  final bool formatThousands;

  @override
  State<DishaCountUpNumber> createState() => _DishaCountUpNumberState();
}

class _DishaCountUpNumberState extends State<DishaCountUpNumber>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  int _fromValue = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: DishaMotion.countUp,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!DishaMotion.shouldAnimate(context)) {
      _controller.value = 1;
    } else if (_controller.status == AnimationStatus.dismissed) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(covariant DishaCountUpNumber oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.target != widget.target) {
      _fromValue = oldWidget.target;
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

  String _format(int value) {
    if (!widget.formatThousands) return '$value';
    final raw = '$value';
    if (raw.length <= 3) return raw;
    final buffer = StringBuffer();
    for (int i = 0; i < raw.length; i++) {
      final remaining = raw.length - i;
      buffer.write(raw[i]);
      if (remaining > 1 && remaining % 3 == 1) {
        buffer.write(',');
      }
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);
    if (!animate) {
      return Text(_format(widget.target), style: widget.style);
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = Curves.easeOutCubic.transform(_controller.value);
        final current =
            (_fromValue + (widget.target - _fromValue) * t).round();
        return Text(_format(current), style: widget.style);
      },
    );
  }
}

/// Fades in and rises 24px when entering the viewport, with optional stagger.
class DishaScrollReveal extends StatefulWidget {
  const DishaScrollReveal({
    super.key,
    required this.child,
    this.scrollController,
    this.staggerIndex = 0,
    this.revealImmediately = false,
  });

  final Widget child;
  final ScrollController? scrollController;
  final int staggerIndex;
  final bool revealImmediately;

  @override
  State<DishaScrollReveal> createState() => _DishaScrollRevealState();
}

class _DishaScrollRevealState extends State<DishaScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _hasTriggered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: DishaMotion.sectionReveal,
    );
    widget.scrollController?.addListener(_checkVisibility);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.revealImmediately) {
        _triggerReveal();
      } else {
        _checkVisibility();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!DishaMotion.shouldAnimate(context)) {
      _hasTriggered = true;
      _controller.value = 1;
    }
  }

  @override
  void didUpdateWidget(covariant DishaScrollReveal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollController != widget.scrollController) {
      oldWidget.scrollController?.removeListener(_checkVisibility);
      widget.scrollController?.addListener(_checkVisibility);
    }
  }

  void _checkVisibility() {
    if (!mounted || _hasTriggered) return;
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox ||
        !renderObject.hasSize ||
        !renderObject.attached) {
      return;
    }
    final topY = renderObject.localToGlobal(Offset.zero).dy;
    final viewportHeight = MediaQuery.sizeOf(context).height;
    if (topY <= viewportHeight * 0.94) {
      _triggerReveal();
    }
  }

  Future<void> _triggerReveal() async {
    if (_hasTriggered || !mounted) return;
    _hasTriggered = true;
    if (!DishaMotion.shouldAnimate(context)) {
      _controller.value = 1;
      return;
    }
    if (widget.staggerIndex > 0) {
      await Future<void>.delayed(DishaMotion.cardStagger * widget.staggerIndex);
    }
    if (mounted) {
      await _controller.forward();
    }
  }

  @override
  void dispose() {
    widget.scrollController?.removeListener(_checkVisibility);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!DishaMotion.shouldAnimate(context)) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeOutCubic.transform(_controller.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, DishaMotion.scrollRisePx * (1 - t)),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Statement section where each word brightens progressively as the user scrolls.
class DishaScrollWordStatement extends StatefulWidget {
  const DishaScrollWordStatement({
    super.key,
    required this.statement,
    required this.scrollController,
  });

  final String statement;
  final ScrollController scrollController;

  @override
  State<DishaScrollWordStatement> createState() =>
      _DishaScrollWordStatementState();
}

class _DishaScrollWordStatementState extends State<DishaScrollWordStatement> {
  double _progress = 0.25;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_updateProgress);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateProgress());
  }

  @override
  void didUpdateWidget(covariant DishaScrollWordStatement oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollController != widget.scrollController) {
      oldWidget.scrollController.removeListener(_updateProgress);
      widget.scrollController.addListener(_updateProgress);
    }
  }

  void _updateProgress() {
    if (!mounted) return;
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox ||
        !renderObject.hasSize ||
        !renderObject.attached) {
      return;
    }
    final topY = renderObject.localToGlobal(Offset.zero).dy;
    final viewportHeight = MediaQuery.sizeOf(context).height;
    // Brightens smoothly as the statement travels from bottom 90% to 38%.
    final startY = viewportHeight * 0.90;
    final endY = viewportHeight * 0.38;
    final next = ((startY - topY) / (startY - endY)).clamp(0.15, 1.0);
    if ((next - _progress).abs() > 0.01) {
      setState(() => _progress = next);
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_updateProgress);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);
    final effectiveProgress = animate ? _progress : 1.0;
    final words = widget.statement.split(' ');
    final dimColor = DishaColors.mutedOnDark.withAlpha(88);

    return Wrap(
      spacing: 7,
      runSpacing: 4,
      children: List.generate(words.length, (index) {
        final wordProgress =
            ((effectiveProgress * words.length) - index).clamp(0.0, 1.0);
        final targetColor = index >= words.length - 2
            ? DishaColors.mint
            : DishaColors.textOnDark;
        final color = Color.lerp(dimColor, targetColor, wordProgress)!;

        return Text(
          words[index],
          style: DishaTypography.h1.copyWith(color: color),
        );
      }),
    );
  }
}
