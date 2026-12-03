import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
// Card with a title and a line chart. Optional fill and dashed reference line. UI only.

class HistoryChartCard extends StatelessWidget {
  const HistoryChartCard({
    super.key,
    required this.title,
    required this.points,
    required this.color,
    this.filled = false,
    this.referenceFraction = 0.32,
  });

  final String title;
  final List<Offset> points; // x and y as fractions, 0.0 to 1.0 (y = 0 is top)
  final Color color;
  final bool filled;
  final double? referenceFraction; // null hides the dashed line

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.caption),
          const SizedBox(height: 10),
          SizedBox(
            height: 60,
            width: double.infinity,
            child: CustomPaint(
              painter: _HistoryPainter(
                points: points,
                color: color,
                filled: filled,
                referenceFraction: referenceFraction,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryPainter extends CustomPainter {
  const _HistoryPainter({
    required this.points,
    required this.color,
    required this.filled,
    required this.referenceFraction,
  });

  final List<Offset> points;
  final Color color;
  final bool filled;
  final double? referenceFraction;

  @override
  void paint(Canvas canvas, Size size) {
    final refFraction = referenceFraction;
    if (refFraction != null) {
      final refPaint = Paint()
        ..color = AppColors.textDisabled
        ..strokeWidth = 1;
      final refY = size.height * refFraction;
      for (double x = 0; x < size.width; x += 6) {
        canvas.drawLine(Offset(x, refY), Offset(x + 3, refY), refPaint);
      }
    }

    if (points.isEmpty) return;

    final linePath = Path();
    final fillPath = Path();
    final first = Offset(
      points.first.dx * size.width,
      points.first.dy * size.height,
    );
    final last = Offset(
      points.last.dx * size.width,
      points.last.dy * size.height,
    );

    fillPath.moveTo(first.dx, size.height);
    for (var i = 0; i < points.length; i++) {
      final p = Offset(points[i].dx * size.width, points[i].dy * size.height);
      if (i == 0) {
        linePath.moveTo(p.dx, p.dy);
      } else {
        linePath.lineTo(p.dx, p.dy);
      }
      fillPath.lineTo(p.dx, p.dy);
    }
    fillPath
      ..lineTo(last.dx, size.height)
      ..close();

    if (filled) {
      canvas.drawPath(
        fillPath,
        Paint()
          ..color = color.withValues(alpha: 0.12)
          ..style = PaintingStyle.fill,
      );
    }

    final linePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(linePath, linePaint);
  }

  @override
  bool shouldRepaint(covariant _HistoryPainter oldDelegate) =>
      oldDelegate.points != points ||
      oldDelegate.color != color ||
      oldDelegate.filled != filled ||
      oldDelegate.referenceFraction != referenceFraction;
}
