import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/safety/presentation/widgets/gas_level_card.dart';
import 'package:synora/core/widgets/status_tile.dart';
import 'package:synora/features/safety/presentation/widgets/ventilation_card.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/core/widgets/module_alert_banner.dart';

// Safety module screen (M4). UI only, values are fixed for now.

class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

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
              title: 'Safety',
              status: 'Online · seen 4 s ago',
              statusColor: AppColors.success,
              onBack: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 18),
            const GasLevelCard(),
            const SizedBox(height: 12),
            const Row(
              children: [
                Expanded(
                  child: StatusTile(
                    label: 'Flame',
                    value: 'Clear',
                    valueColor: AppColors.success,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: StatusTile(label: 'Alarm', value: 'Silent'),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const VentilationCard(),
            const SizedBox(height: 14),
            const ModuleAlertBanner(
              title: 'Gas above 1600 raw',
              message:
                  'Sends a critical alert to everyone in the house and starts the ventilation fan.',
              showDot: false,
            ),
          ],
        ),
      ),
    );
  }
}
