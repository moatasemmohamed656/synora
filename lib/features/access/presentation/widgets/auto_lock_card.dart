import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Auto-lock switch and delay stepper. Writes to devices/access/settings.
class AutoLockCard extends StatelessWidget {
  const AutoLockCard({
    super.key,
    required this.enabled,
    required this.delaySec,
    required this.onEnabledChanged,
    required this.onDelayChanged,
  });

  final bool enabled;
  final int delaySec;
  final ValueChanged<bool> onEnabledChanged;
  final ValueChanged<int> onDelayChanged;

  static const int _step = 5;
  static const int _min = 5;
  static const int _max = 60;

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
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Auto-lock',
                      style: AppTextStyles.label.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Locks again after the door closes',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              Switch(
                value: enabled,
                onChanged: onEnabledChanged,
                activeColor: AppColors.access,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: Text('Delay', style: AppTextStyles.caption)),
              IconButton(
                icon: const Icon(Icons.remove, color: AppColors.textSecondary),
                onPressed: delaySec > _min
                    ? () => onDelayChanged(delaySec - _step)
                    : null,
              ),
              SizedBox(
                width: 56,
                child: Text(
                  '$delaySec s',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.sectionTitle.copyWith(fontSize: 16),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add, color: AppColors.textSecondary),
                onPressed: delaySec < _max
                    ? () => onDelayChanged(delaySec + _step)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}