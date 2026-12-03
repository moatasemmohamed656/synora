import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Fan threshold slider for Climate. Writes to settings/fanThresholdC on release.
class ClimateThresholdCard extends StatefulWidget {
  const ClimateThresholdCard({
    super.key,
    required this.value,
    required this.onChangeEnd,
    this.min = 20,
    this.max = 50,
  });

  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChangeEnd;

  @override
  State<ClimateThresholdCard> createState() => _ClimateThresholdCardState();
}

class _ClimateThresholdCardState extends State<ClimateThresholdCard> {
  double? _dragValue;

  @override
  Widget build(BuildContext context) {
    final shown = (_dragValue ?? widget.value).clamp(widget.min, widget.max);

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
              Text('Fan threshold', style: AppTextStyles.sectionTitle),
              Text(
                '${shown.toStringAsFixed(0)}°C',
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.heat,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          Slider(
            value: shown,
            min: widget.min,
            max: widget.max,
            divisions: (widget.max - widget.min).round(),
            activeColor: AppColors.heat,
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
              Text('${widget.min.toStringAsFixed(0)}°C', style: AppTextStyles.caption),
              Text('${widget.max.toStringAsFixed(0)}°C', style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}