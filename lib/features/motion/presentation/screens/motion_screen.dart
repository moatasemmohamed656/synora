import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/log_card.dart';
import 'package:synora/features/motion/presentation/widgets/motion_hero_card.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/features/motion/presentation/widgets/motion_settings_card.dart';
// Motion module screen. UI only, values are fixed for now.

class MotionScreen extends StatelessWidget {
  const MotionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            ModuleHeader(
              title: 'Motion',
              status: 'Online · seen 5 s ago',
              statusColor: AppColors.success,
              onBack: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 18),
            const MotionHeroCard(),
            const SizedBox(height: 14),
            const MotionSettingsCard(),
            const SizedBox(height: 14),
            const LogCard(
              title: 'Today',
              items: [
                LogItem(
                  text: 'Living room',
                  time: '21:52',
                  dotColor: AppColors.motion,
                ),
                LogItem(
                  text: 'Hallway',
                  time: '20:14',
                  dotColor: AppColors.motion,
                ),
                LogItem(
                  text: 'Hallway',
                  time: '08:03',
                  dotColor: AppColors.textMuted,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
