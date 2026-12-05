import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';

// Motion status hero: concentric rings, detection label, and last movement.
class MotionHeroCard extends StatelessWidget {
  const MotionHeroCard({
    super.key,
    this.detected,
    this.lastMotionAt,
    this.room,
  });

  final bool? detected;
  final int? lastMotionAt;
  final String? room;

  @override
  Widget build(BuildContext context) {
    final isDetected = detected == true;
    final color = isDetected ? AppColors.motion : AppColors.textMuted;

    final String subtitle;
    if (lastMotionAt == null) {
      subtitle = 'No movement recorded yet';
    } else {
      subtitle = 'Last movement ${_timeAgo(lastMotionAt!)} · ${room ?? '--'}';
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 160,
            height: 160,
            child: Stack(
              alignment: Alignment.center,
              children: [
                _ring(160, 0.18, color),
                _ring(112, 0.30, color),
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 1.5),
                  ),
                  child: Center(
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            isDetected ? 'Motion detected' : 'No motion',
            style: AppTextStyles.sectionTitle.copyWith(
              fontSize: 22,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _ring(double size, double alpha, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: alpha), width: 1),
      ),
    );
  }

  String _timeAgo(int seconds) {
    final diff = DateTime.now().difference(
      DateTime.fromMillisecondsSinceEpoch(seconds * 1000),
    );
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inHours < 1) return '${diff.inMinutes} min ago';
    if (diff.inDays < 1) return '${diff.inHours} h ago';
    return '${diff.inDays} d ago';
  }
}
