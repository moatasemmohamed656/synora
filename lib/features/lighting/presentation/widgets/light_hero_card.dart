import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Light level hero: bulb icon, animated lux reading, and room status.
class LightHeroCard extends StatelessWidget {
  const LightHeroCard({super.key, this.lux, this.thresholdLux});

  final double? lux;
  final double? thresholdLux;

  @override
  Widget build(BuildContext context) {
    final String message;
    if (lux == null || thresholdLux == null) {
      message = 'Waiting for sensor';
    } else if (lux! < thresholdLux!) {
      message = 'Room is dark · LED on';
    } else {
      message = 'Room is bright enough · LED off';
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 120,
            height: 96,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(120, 96),
                  painter: _RaysPainter(color: AppColors.lighting),
                ),
                const Icon(
                  Icons.lightbulb_outline,
                  size: 60,
                  color: AppColors.lighting,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              lux == null
                  ? Text(
                      '--',
                      style: AppTextStyles.cardValue.copyWith(fontSize: 44),
                    )
                  : TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: lux!),
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) => Text(
                        value.round().toString(),
                        style: AppTextStyles.cardValue.copyWith(fontSize: 44),
                      ),
                    ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'lux',
                  style: AppTextStyles.caption.copyWith(fontSize: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            message,
            style: AppTextStyles.body.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _RaysPainter extends CustomPainter {
  const _RaysPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.55);
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    for (final degrees in [-150.0, -90.0, -30.0]) {
      final radians = degrees * math.pi / 180;
      final direction = Offset(math.cos(radians), math.sin(radians));
      canvas.drawLine(center + direction * 42, center + direction * 52, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _RaysPainter oldDelegate) =>
      oldDelegate.color != color;
}
