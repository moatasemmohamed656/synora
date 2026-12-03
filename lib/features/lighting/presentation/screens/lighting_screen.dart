import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/lighting/presentation/widgets/light_hero_card.dart';
import 'package:synora/features/lighting/presentation/widgets/led_control_card.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/core/widgets/history_chart_card.dart';
import 'package:synora/core/widgets/threshold_slider_card.dart';

// Lighting module screen. UI only, values are fixed for now.

class LightingScreen extends StatelessWidget {
  const LightingScreen({super.key});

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
              title: 'Lighting',
              status: 'Online · seen 2 s ago',
              statusColor: AppColors.success,
              onBack: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 18),
            const LightHeroCard(),
            const SizedBox(height: 14),
            const LedControlCard(),
            const SizedBox(height: 14),
            const ThresholdSliderCard(
              title: 'Turn on below',
              valueLabel: '300 lux',
              fraction: 0.3,
              minLabel: '0 lux',
              maxLabel: '1000 lux',
              color: AppColors.lighting,
            ),
            const SizedBox(height: 14),
            const HistoryChartCard(
              title: 'Light level, last 6 hours',
              color: AppColors.lighting,
              filled: true,
              referenceFraction: null,
              points: [
                Offset(0.0, 0.82),
                Offset(0.15, 0.75),
                Offset(0.30, 0.60),
                Offset(0.45, 0.42),
                Offset(0.60, 0.30),
                Offset(0.75, 0.36),
                Offset(0.90, 0.44),
                Offset(1.0, 0.52),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
