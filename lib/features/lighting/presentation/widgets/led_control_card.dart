import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// LED mode selector: AUTO, ON, OFF. Writes to devices/lighting/commands/led.
class LedControlCard extends StatelessWidget {
  const LedControlCard({
    super.key,
    required this.command,
    required this.isOn,
    required this.onChanged,
  });

  final String command;
  final bool isOn;
  final ValueChanged<String> onChanged;

  static const _options = ['AUTO', 'ON', 'OFF'];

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
                  Text('LED', style: AppTextStyles.sectionTitle),
                  const SizedBox(height: 2),
                  Text(
                    command == 'AUTO' ? 'Automatic below threshold' : 'Manual',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isOn
                      ? AppColors.success.withValues(alpha: 0.14)
                      : AppColors.surfaceHigh,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  isOn ? 'ON' : 'OFF',
                  style: AppTextStyles.badge.copyWith(
                    color: isOn ? AppColors.success : AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final option in _options) ...[
                Expanded(
                  child: _ModeButton(
                    label: option,
                    selected: command == option,
                    onTap: () => onChanged(option),
                  ),
                ),
                if (option != _options.last) const SizedBox(width: 8),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.lighting : AppColors.surfaceHigh,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          label,
          style: AppTextStyles.label.copyWith(
            color: selected ? AppColors.onPrimary : AppColors.textSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
