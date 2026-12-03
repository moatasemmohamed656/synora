import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/toggle_row.dart';

// Armed, light, and light-duration settings. UI only.

class MotionSettingsCard extends StatelessWidget {
  const MotionSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: ToggleRow(
              title: 'Armed',
              subtitle: 'Send alerts when motion is seen',
              isOn: true,
              activeColor: AppColors.motion,
            ),
          ),
          const Divider(height: 1, color: AppColors.divider),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: ToggleRow(
              title: 'Turn on light',
              subtitle: 'Lights up when motion is detected',
              isOn: true,
              activeColor: AppColors.motion,
            ),
          ),
          const Divider(height: 1, color: AppColors.divider),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: _ValueRow(
              title: 'Light stays on for',
              subtitle: 'After the last movement',
              value: '2 min',
            ),
          ),
        ],
      ),
    );
  }
}

class _ValueRow extends StatelessWidget {
  const _ValueRow({
    required this.title,
    required this.subtitle,
    required this.value,
  });

  final String title;
  final String subtitle;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.label.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 2),
              Text(subtitle, style: AppTextStyles.caption),
            ],
          ),
        ),
        Text(
          value,
          style: AppTextStyles.sectionTitle.copyWith(
            fontSize: 18,
            color: AppColors.motion,
          ),
        ),
      ],
    );
  }
}
