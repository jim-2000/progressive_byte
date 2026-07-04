import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class MapPreview extends StatelessWidget {
  const MapPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Container(
        height: 190,
        width: double.infinity,
        decoration: BoxDecoration(
          color: isLight ? LightColors.surfaceAlt : DarkColors.surfaceAlt,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: const Size(double.infinity, 190),
              painter: _MapGridPainter(isLight: isLight),
            ),
            SizedBox(
              width: 108,
              height: 108,
              child: CustomPaint(painter: _DashedCirclePainter()),
            ),
            const Positioned(
              bottom: 190 / 2 - 6,
              child: Icon(Icons.location_on_rounded, size: 42, color: BrandColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  final bool isLight;
  _MapGridPainter({required this.isLight});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = (isLight ? LightColors.border : DarkColors.border).withValues(alpha: 0.9)
      ..strokeWidth = 0.7;

    const step = 28.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_MapGridPainter old) => old.isLight != isLight;
}

class _DashedCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = BrandColors.primary.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 1;

    const segments = 22;
    const gapFraction = 0.28;
    final segmentAngle = (2 * math.pi) / segments;
    final sweepAngle = segmentAngle * (1 - gapFraction);

    for (int i = 0; i < segments; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        segmentAngle * i,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
