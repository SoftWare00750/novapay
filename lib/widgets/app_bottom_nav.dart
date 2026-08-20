import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class NavTab {
  final String label;
  final IconData icon;
  const NavTab(this.label, this.icon);
}

const List<NavTab> kNavTabs = [
  NavTab('Home', Icons.home_rounded),
  NavTab('Search', Icons.search_rounded),
  NavTab('Message', Icons.mail_outline_rounded),
  NavTab('Setting', Icons.settings_rounded),
];

/// The persistent bottom bar seen on almost every screen in the design:
/// three plain icons plus one active "pill" (icon + label on a gradient).
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(kNavTabs.length, (index) {
            final tab = kNavTabs[index];
            final active = index == currentIndex;
            return GestureDetector(
              onTap: () => onTap(index),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                padding: EdgeInsets.symmetric(
                  horizontal: active ? 18 : 12,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: active ? AppColors.buttonGradient : null,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      tab.icon,
                      size: 20,
                      color: active ? Colors.white : AppColors.textMuted,
                    ),
                    if (active) ...[
                      const SizedBox(width: 8),
                      Text(
                        tab.label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
