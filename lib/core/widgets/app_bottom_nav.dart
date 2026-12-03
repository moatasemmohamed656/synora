import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
// Modern animated bottom navigation bar, built on google_nav_bar and styled with AppColors.

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.navBar,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.35),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: GNav(
          selectedIndex: currentIndex,
          onTabChange: onTap,
          gap: 8,
          iconSize: 22,
          color: AppColors.textMuted,
          activeColor: AppColors.primary,
          tabBackgroundColor: AppColors.primary.withValues(alpha: 0.14),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          tabs: const [
            GButton(icon: Icons.home_rounded, text: 'Home'),
            GButton(icon: Icons.notifications_rounded, text: 'Alerts'),
            GButton(icon: Icons.settings_rounded, text: 'Settings'),
          ],
        ),
      ),
    );
  }
}
