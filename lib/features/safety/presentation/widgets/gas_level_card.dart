import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Gas level card: raw ADC value (0 - 4095) and a gradient bar. UI only.

class GasLevelCard extends StatelessWidget {
  const GasLevelCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Gas level',
                style: AppTextStyles.label.copyWith(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Row(
                children: [
                  Text(
                    '1230',
                    style: AppTextStyles.cardValue.copyWith(fontSize: 22),
                  ),
                  Text(' / 4095', style: AppTextStyles.caption),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Gradient bar with a marker at the current value (30%)
          SizedBox(
            height: 18,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 10,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.success,
                        AppColors.primary,
                        AppColors.critical,
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: const Alignment(-0.4, 0),
                  child: Container(
                    width: 4,
                    height: 18,
                    decoration: BoxDecoration(
                      color: AppColors.text,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Safe', style: AppTextStyles.caption),
              Text('Alert at 1600', style: AppTextStyles.caption),
              Text('4095', style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
