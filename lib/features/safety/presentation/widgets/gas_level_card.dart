import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Gas level card: animated raw value (0 - 4095) and a gradient bar with a moving marker.
class GasLevelCard extends StatelessWidget {
  const GasLevelCard({super.key, this.gasRaw, this.threshold});

  final double? gasRaw;
  final double? threshold;

  static const double _maxRaw = 4095;
  static const Duration _anim = Duration(milliseconds: 600);

  @override
  Widget build(BuildContext context) {
    final gas = gasRaw;
    final limit = threshold ?? 1600;
    final fraction = gas == null
        ? 0.0
        : (gas / _maxRaw).clamp(0.0, 1.0).toDouble();
    final isAlert = gas != null && gas >= limit;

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
              Text(
                'Gas level',
                style: AppTextStyles.label.copyWith(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Row(
                children: [
                  gas == null
                      ? Text(
                          '--',
                          style: AppTextStyles.cardValue.copyWith(
                            fontSize: 22,
                            color: AppColors.text,
                          ),
                        )
                      : TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0, end: gas),
                          duration: _anim,
                          curve: Curves.easeOutCubic,
                          builder: (context, value, _) => Text(
                            value.round().toString(),
                            style: AppTextStyles.cardValue.copyWith(
                              fontSize: 22,
                              color: isAlert
                                  ? AppColors.critical
                                  : AppColors.text,
                            ),
                          ),
                        ),
                  Text(' / 4095', style: AppTextStyles.caption),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 18,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 10,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.success,
                        AppColors.primary,
                        AppColors.critical,
                      ],
                    ),
                  ),
                ),
                // Marker slides to the new position.
                AnimatedAlign(
                  alignment: Alignment(fraction * 2 - 1, 0),
                  duration: _anim,
                  curve: Curves.easeOutCubic,
                  child: Container(
                    width: 4,
                    height: 18,
                    decoration: BoxDecoration(
                      color: AppColors.text,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Safe', style: AppTextStyles.caption),
              Text('Alert at ${limit.round()}', style: AppTextStyles.caption),
              Text('4095', style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
