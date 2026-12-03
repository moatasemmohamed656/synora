import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/toggle_row.dart';

// Auto-lock toggle and delay stepper. UI only.

class AutoLockCard extends StatelessWidget {
  const AutoLockCard({super.key});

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
          ToggleRow(
            title: 'Auto-lock',
            subtitle: 'Locks again after the door closes',
            isOn: true,
            activeColor: AppColors.access,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text('Delay', style: AppTextStyles.caption),
              ),
              const _StepButton(label: '−'),
              const SizedBox(width: 12),
              SizedBox(
                width: 56,
                child: Text(
                  '10 s',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.sectionTitle.copyWith(fontSize: 16),
                ),
              ),
              const SizedBox(width: 12),
              const _StepButton(label: '+'),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: AppTextStyles.sectionTitle.copyWith(fontSize: 18),
      ),
    );
  }
}
