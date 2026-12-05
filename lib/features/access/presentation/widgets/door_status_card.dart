import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Door state card: lock state, distance sensor reading, and illustration.
class DoorStatusCard extends StatelessWidget {
  const DoorStatusCard({super.key, this.lockState, this.distanceCm});

  final String? lockState;
  final double? distanceCm;

  @override
  Widget build(BuildContext context) {
    final isLocked = lockState == 'LOCKED';
    final color = isLocked ? AppColors.access : AppColors.primary;

    final String label;
    if (lockState == null) {
      label = 'Waiting for lock';
    } else {
      label = isLocked ? 'Locked' : 'Unlocked';
    }

    final String sensorText = distanceCm == null
        ? 'Waiting for sensor'
        : 'Sensor reads ${distanceCm!.round()} cm';

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _DoorIllustration(color: color),
          const SizedBox(height: 18),
          Text(
            label,
            style: AppTextStyles.sectionTitle.copyWith(
              fontSize: 22,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            sensorText,
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _DoorIllustration extends StatelessWidget {
  const _DoorIllustration({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 112,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color, width: 2.5),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: Align(
          alignment: const Alignment(0.7, 0.1),
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}