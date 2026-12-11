import 'package:flutter/material.dart';

import '../theme/disha_theme.dart';

enum DishaButtonVariant {
  primary,
  reward,
}

/// Tactile 56px full-width button with a solid 4px darker bottom edge,
/// 0.97 press scale, and full support for default, pressed, disabled,
/// and loading states.
class DishaButton extends StatefulWidget {
  const DishaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = DishaButtonVariant.primary,
    this.isLoading = false,
    this.leadingIcon,
    this.trailingIcon,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final DishaButtonVariant variant;
  final bool isLoading;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final bool fullWidth;

  @override
  State<DishaButton> createState() => _DishaButtonState();
}

class _DishaButtonState extends State<DishaButton> {
  bool _isPressed = false;

  bool get _isInteractive => widget.onPressed != null && !widget.isLoading;

  void _setPressed(bool value) {
    if (!_isInteractive || _isPressed == value) return;
    setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);
    final isDisabled = widget.onPressed == null;

    final Color faceColor;
    final Color edgeColor;
    final Color foregroundColor;

    if (isDisabled) {
      faceColor = DishaColors.locked;
      edgeColor = const Color(0xFF8F9B97);
      foregroundColor = DishaColors.textOnLight;
    } else if (widget.variant == DishaButtonVariant.reward) {
      faceColor = DishaColors.sunriseOrange;
      edgeColor = DishaColors.sunriseOrangeEdge;
      foregroundColor = DishaColors.textOnLight;
    } else {
      faceColor = DishaColors.growthGreen;
      edgeColor = DishaColors.growthGreenEdge;
      foregroundColor = DishaColors.textOnDark;
    }

    final double topOffset =
        (_isPressed && _isInteractive) ? DishaSpacing.buttonBottomEdge : 0;
    final double bottomEdge =
        (_isPressed && _isInteractive) ? 0 : DishaSpacing.buttonBottomEdge;
    final double scale =
        (_isPressed && _isInteractive && animate) ? DishaMotion.pressedScale : 1;

    final Widget content = widget.isLoading
        ? SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
            ),
          )
        : Row(
            mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.leadingIcon != null) ...[
                Icon(widget.leadingIcon, color: foregroundColor, size: 22),
                const SizedBox(width: DishaSpacing.xs),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 2,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: DishaTypography.button.copyWith(color: foregroundColor),
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: DishaSpacing.xs),
                Icon(widget.trailingIcon, color: foregroundColor, size: 22),
              ],
            ],
          );

    return Semantics(
      button: true,
      enabled: _isInteractive,
      label: widget.label,
      child: AnimatedScale(
        scale: scale,
        duration: animate ? DishaMotion.tapScale : Duration.zero,
        curve: Curves.easeOutCubic,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _isInteractive ? (_) => _setPressed(true) : null,
          onTapUp: _isInteractive ? (_) => _setPressed(false) : null,
          onTapCancel: _isInteractive ? () => _setPressed(false) : null,
          onTap: _isInteractive ? widget.onPressed : null,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: DishaSpacing.mainButtonHeight,
              minWidth: widget.fullWidth ? double.infinity : DishaSpacing.minTouchTarget,
            ),
            child: AnimatedPadding(
              duration: animate ? DishaMotion.tapScale : Duration.zero,
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.only(top: topOffset),
              child: Container(
                decoration: BoxDecoration(
                  color: edgeColor,
                  borderRadius: DishaRadius.buttonBorder,
                ),
                padding: EdgeInsets.only(bottom: bottomEdge),
                child: Container(
                  constraints: const BoxConstraints(
                    minHeight:
                        DishaSpacing.mainButtonHeight - DishaSpacing.buttonBottomEdge,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: DishaSpacing.lg,
                    vertical: DishaSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: faceColor,
                    borderRadius: DishaRadius.buttonBorder,
                  ),
                  alignment: Alignment.center,
                  child: content,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
