import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Temperature ring, humidity, and sensor health.
class ClimateReadingCard extends StatelessWidget {
  const ClimateReadingCard({super.key, this.temperature, this.humidity});

  final double? temperature;
  final int? humidity;

  // Temperature that fills the ring completely.
  static const double _ringMaxC = 50;

  @override
  Widget build(BuildContext context) {
    final hasTemp = temperature != null;
    final hasAnyData = hasTemp || humidity != null;

    final ringValue = hasTemp
        ? (temperature! / _ringMaxC).clamp(0.0, 1.0)
        : 0.0;
    final tempText = hasTemp ? temperature!.toStringAsFixed(1) : '--';
    final humidityText = humidity != null ? '$humidity%' : '--';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: CircularProgressIndicator(
                    value: ringValue,
                    strokeWidth: 9,
                    strokeCap: StrokeCap.round,
                    backgroundColor: AppColors.surfaceHigh,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.heat,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      tempText,
                      style: AppTextStyles.cardValue.copyWith(fontSize: 28),
                    ),
                    Text('°C', style: AppTextStyles.caption),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Humidity', style: AppTextStyles.caption),
                const SizedBox(height: 2),
                Text(
                  humidityText,
                  style: AppTextStyles.sectionTitle.copyWith(fontSize: 24),
                ),
                const SizedBox(height: 16),
                Text('Sensor', style: AppTextStyles.caption),
                const SizedBox(height: 2),
                Text(
                  hasAnyData ? 'Healthy' : 'Waiting',
                  style: AppTextStyles.label.copyWith(
                    color: hasAnyData ? AppColors.success : AppColors.textMuted,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
