import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../theme/disha_theme.dart';

/// White 5-tab bottom navigation bar with a Mint (#D9F7EA) pill on the active tab.
class DishaBottomBar extends StatelessWidget {
  const DishaBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.strings,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final DishaStrings strings;

  @override
  Widget build(BuildContext context) {
    final animate = DishaMotion.shouldAnimate(context);
    final items = <_NavItem>[
      _NavItem(
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
        label: strings.navHome,
      ),
      _NavItem(
        icon: Icons.explore_outlined,
        activeIcon: Icons.explore_rounded,
        label: strings.navQuiz,
      ),
      _NavItem(
        icon: Icons.route_outlined,
        activeIcon: Icons.route_rounded,
        label: strings.navRoadmap,
      ),
      _NavItem(
        icon: Icons.menu_book_outlined,
        activeIcon: Icons.menu_book_rounded,
        label: strings.navLearn,
      ),
      _NavItem(
        icon: Icons.person_outline_rounded,
        activeIcon: Icons.person_rounded,
        label: strings.navProfile,
      ),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: DishaColors.cardLight,
        border: Border(
          top: BorderSide(color: DishaColors.borderLight, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x1406302A),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DishaSpacing.xs,
            vertical: DishaSpacing.xs,
          ),
          child: Row(
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = index == currentIndex;

              return Expanded(
                child: Semantics(
                  button: true,
                  selected: isSelected,
                  label: item.label,
                  child: InkWell(
                    onTap: () => onTap(index),
                    borderRadius: DishaRadius.pillBorder,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minHeight: DishaSpacing.minTouchTarget,
                      ),
                      child: AnimatedContainer(
                        duration: animate
                            ? const Duration(milliseconds: 200)
                            : Duration.zero,
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.symmetric(
                          horizontal: DishaSpacing.xxs,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? DishaColors.mint
                              : Colors.transparent,
                          borderRadius: DishaRadius.pillBorder,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              isSelected ? item.activeIcon : item.icon,
                              size: 22,
                              color: isSelected
                                  ? DishaColors.deepForest
                                  : DishaColors.mutedOnLight,
                            ),
                            const SizedBox(height: 2),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                item.label,
                                maxLines: 1,
                                style: DishaTypography.label.copyWith(
                                  fontSize: 12.5,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? DishaColors.textOnLight
                                      : DishaColors.mutedOnLight,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}
