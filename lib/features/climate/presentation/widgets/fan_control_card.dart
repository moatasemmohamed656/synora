import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/segmented_control.dart';
// Fan status and ON / OFF / AUTO selector. UI only.

class FanControlCard extends StatelessWidget {
  const FanControlCard({super.key});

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Fan', style: AppTextStyles.sectionTitle),
                  const SizedBox(height: 2),
                  Text('Running · automatic', style: AppTextStyles.caption),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'ON',
                  style: AppTextStyles.badge.copyWith(color: AppColors.success),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const SegmentedControl(
            options: ['ON', 'OFF', 'AUTO'],
            selectedIndex: 2,
            selectedColor: AppColors.heat,
          ),
        ],
      ),
    );
  }
}
