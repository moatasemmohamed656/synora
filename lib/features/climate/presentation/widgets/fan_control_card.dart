import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Fan mode selector: AUTO, ON, OFF. Writes to devices/climate/commands/fan.
class FanControlCard extends StatelessWidget {
  const FanControlCard({
    super.key,
    required this.command,
    required this.onChanged,
  });

  final String command;
  final ValueChanged<String> onChanged;

  static const _options = ['AUTO', 'ON', 'OFF'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Fan', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 4),
          Text('Mode', style: AppTextStyles.caption),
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
          color: selected ? AppColors.primary : AppColors.surfaceHigh,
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