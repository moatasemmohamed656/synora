import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// lib/screens/home/widgets/house_status_card.dart
// House status card: online ring, title, subtitle, and active alert. UI only.
// Uses AppColors and AppTextStyles only.

class HouseStatusCard extends StatelessWidget {
  const HouseStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Online ring
          SizedBox(
            width: 100,
            height: 100,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 96,
                  height: 96,
                  child: CircularProgressIndicator(
                    value: 0.8,
                    strokeWidth: 8,
                    strokeCap: StrokeCap.round,
                    backgroundColor: AppColors.surfaceHigh,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.success,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '4/5',
                      style: AppTextStyles.sectionTitle.copyWith(fontSize: 18),
                    ),
                    Text(
                      'ONLINE',
                      style: AppTextStyles.caption.copyWith(fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('House is healthy', style: AppTextStyles.sectionTitle),
                const SizedBox(height: 6),
                Text(
                  'One module is offline. One alert needs attention.',
                  style: AppTextStyles.body,
                ),
                const SizedBox(height: 6),
                Text(
                  '1 active alert',
                  style: AppTextStyles.label.copyWith(
                    color: AppColors.critical,
                    fontWeight: FontWeight.w600,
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
