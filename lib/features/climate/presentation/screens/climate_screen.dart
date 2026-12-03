import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/climate/presentation/widgets/fan_control_card.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/core/widgets/history_chart_card.dart';
import 'package:synora/features/climate/presentation/widgets/climate_reading_card.dart';
import 'package:synora/core/widgets/threshold_slider_card.dart';
import 'package:synora/core/widgets/module_alert_banner.dart';
// Climate module screen. UI only, values are fixed for now.

class ClimateScreen extends StatelessWidget {
  const ClimateScreen({super.key});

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
              title: 'Climate',
              status: 'Online · seen 3 s ago',
              statusColor: AppColors.success,
              onBack: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 18),
            const ModuleAlertBanner(
              title: 'Temperature above 35°C',
              message: 'Fan switched on automatically at 21:58',
            ),
            const SizedBox(height: 16),
            const ClimateReadingCard(),
            const SizedBox(height: 14),
            const FanControlCard(),
            const SizedBox(height: 14),
            const ThresholdSliderCard(
              title: 'Turn on above',
              valueLabel: '35°C',
              fraction: 0.7,
              minLabel: '20°C',
              midLabel: 'Hysteresis 2°C',
              maxLabel: '40°C',
              color: AppColors.heat,
            ),
            const SizedBox(height: 14),
            const HistoryChartCard(
              title: 'Last 24 hours',
              color: AppColors.heat,
              points: [
                Offset(0.0, 0.80),
                Offset(0.12, 0.75),
                Offset(0.30, 0.68),
                Offset(0.50, 0.58),
                Offset(0.70, 0.35),
                Offset(0.85, 0.20),
                Offset(1.0, 0.22),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
