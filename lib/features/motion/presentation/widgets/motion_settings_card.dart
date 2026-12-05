import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Armed, light, and light-duration settings. Writes to devices/motion/settings.
class MotionSettingsCard extends StatelessWidget {
  const MotionSettingsCard({
    super.key,
    required this.armed,
    required this.lightOnMotion,
    required this.holdMinutes,
    required this.onArmedChanged,
    required this.onLightChanged,
    required this.onHoldChanged,
  });

  final bool armed;
  final bool lightOnMotion;
  final int holdMinutes;
  final ValueChanged<bool> onArmedChanged;
  final ValueChanged<bool> onLightChanged;
  final ValueChanged<int> onHoldChanged;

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
          _SwitchRow(
            title: 'Armed',
            subtitle: 'Send alerts when motion is seen',
            value: armed,
            onChanged: onArmedChanged,
          ),
          const Divider(height: 1, color: AppColors.divider),
          _SwitchRow(
            title: 'Turn on light',
            subtitle: 'Lights up when motion is detected',
            value: lightOnMotion,
            onChanged: onLightChanged,
          ),
          const Divider(height: 1, color: AppColors.divider),
          _HoldRow(minutes: holdMinutes, onChanged: onHoldChanged),
        ],
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: _Labels(title: title, subtitle: subtitle),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.motion,
          ),
        ],
      ),
    );
  }
}

class _HoldRow extends StatelessWidget {
  const _HoldRow({required this.minutes, required this.onChanged});

  final int minutes;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const Expanded(
            child: _Labels(
              title: 'Light stays on for',
              subtitle: 'After the last movement',
            ),
          ),
          IconButton(
            icon: const Icon(Icons.remove, color: AppColors.textSecondary),
            onPressed: minutes > 1 ? () => onChanged(minutes - 1) : null,
          ),
          Text(
            '$minutes min',
            style: AppTextStyles.sectionTitle.copyWith(
              fontSize: 16,
              color: AppColors.motion,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add, color: AppColors.textSecondary),
            onPressed: minutes < 10 ? () => onChanged(minutes + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _Labels extends StatelessWidget {
  const _Labels({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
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
    );
  }
}
