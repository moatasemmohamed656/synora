import 'package:flutter/material.dart';
import 'package:synora/core/app_style.dart';
import 'package:synora/core/appcolors.dart';
import 'package:synora/screens/home_screen.dart';
import 'package:synora/widgets/app_bottom_nav.dart';
// Root shell: keeps the three tabs alive and shows the bottom navigation bar.

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(),
          const _PlaceholderTab(title: 'Alerts'),
          const _PlaceholderTab(title: 'Settings'),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}

// Temporary until the Alerts and Settings screens are built.
class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(child: Text(title, style: AppTextStyles.sectionTitle)),
    );
  }
}
