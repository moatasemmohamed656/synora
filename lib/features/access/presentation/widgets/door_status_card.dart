import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
// Door state card: door illustration, lock state, and sensor reading. UI only.

class DoorStatusCard extends StatelessWidget {
  const DoorStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          const _DoorIllustration(),
          const SizedBox(height: 18),
          Text(
            'Locked',
            style: AppTextStyles.sectionTitle.copyWith(
              fontSize: 22,
              color: AppColors.access,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Door is closed · Sensor reads 4 cm',
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _DoorIllustration extends StatelessWidget {
  const _DoorIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 112,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.access, width: 2.5),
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
            decoration: const BoxDecoration(
              color: AppColors.access,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
