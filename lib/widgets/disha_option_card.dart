import 'package:flutter/material.dart';

import '../theme/disha_theme.dart';

/// Selectable option card used in Quiz (2x2 picture cards) and Profile selectors.
///
/// Selected state: 3px Growth Green (#178A5B) border, Mint (#D9F7EA) fill,
/// and a check icon so meaning is never shown by colour alone.
class DishaOptionCard extends StatefulWidget {
  const DishaOptionCard({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.emoji,
    this.leadingIcon,
    this.compact = false,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final String? emoji;
  final IconData? leadingIcon;
  final bool compact;

  @override
  State<DishaOptionCard> createState() => _DishaOptionCardState();
}

class _DishaOptionCardState extends State<DishaOptionCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);
    final scale = (_isPressed && animate) ? DishaMotion.pressedScale : 1.0;

    return Semantics(
      button: true,
      selected: widget.isSelected,
      label: widget.label,
      child: AnimatedScale(
        scale: scale,
        duration: animate ? DishaMotion.tapScale : Duration.zero,
        curve: Curves.easeOutCubic,
        child: GestureDetector(
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          onTap: widget.onTap,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: widget.compact ? DishaSpacing.minTouchTarget : 124,
              minWidth: DishaSpacing.minTouchTarget,
            ),
            child: AnimatedContainer(
              duration:
                  animate ? const Duration(milliseconds: 180) : Duration.zero,
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.all(
                widget.compact ? DishaSpacing.sm : DishaSpacing.md,
              ),
              decoration: BoxDecoration(
                color:
                    widget.isSelected ? DishaColors.mint : DishaColors.cardLight,
                borderRadius: DishaRadius.cardBorder,
                border: Border.all(
                  color: widget.isSelected
                      ? DishaColors.growthGreen
                      : DishaColors.borderLight,
                  width: widget.isSelected ? 3 : 1,
                ),
                boxShadow: DishaSurfaces.lightShadow,
              ),
              child: widget.compact
                  ? _buildCompactContent()
                  : _buildPictureCardContent(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPictureCardContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.emoji != null)
              Text(
                widget.emoji!,
                style: const TextStyle(fontSize: 34, height: 1.1),
              )
            else if (widget.leadingIcon != null)
              Icon(
                widget.leadingIcon,
                size: 32,
                color: DishaColors.deepForest,
              ),
            if (widget.isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: DishaColors.growthGreen,
                size: 24,
              )
            else
              const Icon(
                Icons.radio_button_unchecked_rounded,
                color: DishaColors.borderLight,
                size: 22,
              ),
          ],
        ),
        const SizedBox(height: DishaSpacing.sm),
        Text(
          widget.label,
          maxLines: 2,
          softWrap: true,
          overflow: TextOverflow.ellipsis,
          style: DishaTypography.button.copyWith(
            color: DishaColors.textOnLight,
          ),
        ),
      ],
    );
  }

  Widget _buildCompactContent() {
    return Row(
      children: [
        if (widget.emoji != null) ...[
          Text(widget.emoji!, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: DishaSpacing.xs),
        ] else if (widget.leadingIcon != null) ...[
          Icon(widget.leadingIcon, size: 20, color: DishaColors.deepForest),
          const SizedBox(width: DishaSpacing.xs),
        ],
        Expanded(
          child: Text(
            widget.label,
            maxLines: 2,
            softWrap: true,
            overflow: TextOverflow.ellipsis,
            style: DishaTypography.button.copyWith(
              fontSize: 16,
              color: DishaColors.textOnLight,
            ),
          ),
        ),
        const SizedBox(width: DishaSpacing.xs),
        Icon(
          widget.isSelected
              ? Icons.check_circle_rounded
              : Icons.radio_button_unchecked_rounded,
          color: widget.isSelected
              ? DishaColors.growthGreen
              : DishaColors.mutedOnLight,
          size: 20,
        ),
      ],
    );
  }
}
