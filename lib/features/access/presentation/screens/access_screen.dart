import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/log_card.dart';
import 'package:synora/features/access/presentation/widgets/auto_lock_card.dart';
import 'package:synora/features/access/presentation/widgets/door_status_card.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/features/access/presentation/widgets/access_action_buttons.dart';

// Access module screen. UI only, values are fixed for now.

class AccessScreen extends StatelessWidget {
  const AccessScreen({super.key});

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
              title: 'Access',
              status: 'Last seen 14 min ago',
              statusColor: AppColors.textMuted,
              onBack: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 18),
            const DoorStatusCard(),
            const SizedBox(height: 14),
            const AccessActionButtons(),
            const SizedBox(height: 14),
            const AutoLockCard(),
            const SizedBox(height: 14),
            const LogCard(
              title: 'Recent',
              items: [
                LogItem(text: 'Opened by Ahmed (app)', time: '18:40'),
                LogItem(text: 'Auto-locked', time: '18:40'),
                LogItem(text: 'Opened by keypad', time: '07:12'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
