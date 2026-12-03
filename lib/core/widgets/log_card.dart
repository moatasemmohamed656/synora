import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
// Log card with a title and timestamped events. Optional colored dot per item. UI only.

class LogCard extends StatelessWidget {
  const LogCard({
    super.key,
    required this.title,
    required this.items,
  });

  final String title;
  final List<LogItem> items;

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
          Text(title, style: AppTextStyles.caption),
          const SizedBox(height: 10),
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            items[i],
          ],
        ],
      ),
    );
  }
}

class LogItem extends StatelessWidget {
  const LogItem({
    super.key,
    required this.text,
    required this.time,
    this.dotColor,
  });

  final String text;
  final String time;
  final Color? dotColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (dotColor != null) ...[
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.label.copyWith(fontWeight: FontWeight.w500),
          ),
        ),
        Text(time, style: AppTextStyles.caption),
      ],
    );
  }
}
