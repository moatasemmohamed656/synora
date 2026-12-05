import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/safety/presentation/widgets/buzzer_test_row.dart';

// Ventilation auto switch and buzzer test. Writes to devices/safety.
class VentilationCard extends StatelessWidget {
  const VentilationCard({
    super.key,
    required this.autoEnabled,
    required this.onAutoChanged,
    required this.onBuzzerTest,
  });

  final bool autoEnabled;
  final ValueChanged<bool> onAutoChanged;
  final VoidCallback onBuzzerTest;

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
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ventilation fan',
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.text,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Starts automatically on gas alert',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              Switch(
                value: autoEnabled,
                onChanged: onAutoChanged,
                activeColor: AppColors.critical,
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 16),
          BuzzerTestRow(onTest: onBuzzerTest),
        ],
      ),
    );
  }
}
