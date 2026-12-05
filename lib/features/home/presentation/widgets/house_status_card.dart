import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

class HouseStatusCard extends StatelessWidget {
  const HouseStatusCard({
    super.key,
    required this.onlineCount,
    required this.totalCount,
    required this.alertCount,
  });

  final int onlineCount;
  final int totalCount;
  final int alertCount;

  @override
  Widget build(BuildContext context) {
    final hasAlert = alertCount > 0;
    final color = hasAlert ? AppColors.critical : AppColors.success;
    final fraction = totalCount == 0 ? 0.0 : onlineCount / totalCount;

    final String title;
    if (hasAlert) {
      title = 'Attention needed';
    } else if (onlineCount == totalCount) {
      title = 'House is healthy';
    } else {
      title = 'Some modules are offline';
    }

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
            width: 100,
            height: 100,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 96,
                  height: 96,
                  child: CircularProgressIndicator(
                    value: fraction,
                    strokeWidth: 8,
                    strokeCap: StrokeCap.round,
                    backgroundColor: AppColors.surfaceHigh,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$onlineCount/$totalCount',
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.sectionTitle),
                const SizedBox(height: 6),
                Text(
                  'Modules online: $onlineCount of $totalCount',
                  style: AppTextStyles.body,
                ),
                const SizedBox(height: 6),
                Text(
                  hasAlert
                      ? '$alertCount active alert${alertCount > 1 ? 's' : ''}'
                      : 'No active alerts',
                  style: AppTextStyles.label.copyWith(
                    color: hasAlert ? AppColors.critical : AppColors.textMuted,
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