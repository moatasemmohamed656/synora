import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/theme/app_style.dart';

class ModuleCard extends StatelessWidget {
  const ModuleCard({
    super.key,
    required this.name,
    required this.icon,
    required this.accent,
    required this.value,
    required this.subtitle,
    required this.statusColor,
    this.subtitleColor = AppColors.textMuted, required Future<void> Function() onTap,
  });

  final String name;
  final IconData icon;
  final Color accent;
  final String value;
  final String subtitle;
  final Color statusColor;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        children: [
          // Accent bar on the left
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 3,
            child: ColoredBox(color: accent),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 7, 16, 7),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(icon, size: 20, color: accent),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(name, style: AppTextStyles.caption),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: AppTextStyles.cardValue.copyWith(fontSize: 18),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTextStyles.caption.copyWith(
                    color: subtitleColor,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
