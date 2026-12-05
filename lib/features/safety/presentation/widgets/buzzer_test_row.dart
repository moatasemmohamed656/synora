import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Test buzzer row. Tapping Test writes commands/buzzerTest = true.
class BuzzerTestRow extends StatelessWidget {
  const BuzzerTestRow({super.key, this.onTest});

  final VoidCallback? onTest;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Test buzzer',
                style: AppTextStyles.label.copyWith(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 2),
              Text('Short 2 second sound', style: AppTextStyles.caption),
            ],
          ),
        ),
        GestureDetector(
          onTap: onTest,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.critical),
            ),
            child: Text(
              'Test',
              style: AppTextStyles.label.copyWith(
                color: AppColors.critical,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}