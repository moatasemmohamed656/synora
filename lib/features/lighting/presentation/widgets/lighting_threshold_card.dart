import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Light threshold slider. Writes settings/lightThresholdLux on release.
class LightingThresholdCard extends StatefulWidget {
  const LightingThresholdCard({
    super.key,
    required this.value,
    required this.onChangeEnd,
  });

  final double value;
  final ValueChanged<double> onChangeEnd;

  static const double _min = 0;
  static const double _max = 1000;

  @override
  State<LightingThresholdCard> createState() => _LightingThresholdCardState();
}

class _LightingThresholdCardState extends State<LightingThresholdCard> {
  double? _dragValue;

  @override
  Widget build(BuildContext context) {
    final shown = (_dragValue ?? widget.value).clamp(
      LightingThresholdCard._min,
      LightingThresholdCard._max,
    );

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
              Text('Turn LED on below', style: AppTextStyles.sectionTitle),
              Text(
                '${shown.round()} lux',
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.lighting,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          Slider(
            value: shown,
            min: LightingThresholdCard._min,
            max: LightingThresholdCard._max,
            divisions: 100,
            activeColor: AppColors.lighting,
            inactiveColor: AppColors.surfaceHigh,
            onChanged: (v) => setState(() => _dragValue = v),
            onChangeEnd: (v) {
              widget.onChangeEnd(v);
              setState(() => _dragValue = null);
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('0 lux', style: AppTextStyles.caption),
              Text('1000 lux', style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
