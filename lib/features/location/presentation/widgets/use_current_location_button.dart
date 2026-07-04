import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:progressive_byte/core/services/geo_location_service.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class UseCurrentLocationButton extends StatefulWidget {
  final LocationService geoLocationService;
  final void Function(double lat, double lng, String name) onResult;

  const UseCurrentLocationButton({
    super.key,
    required this.geoLocationService,
    required this.onResult,
  });

  @override
  State<UseCurrentLocationButton> createState() => _UseCurrentLocationButtonState();
}

class _UseCurrentLocationButtonState extends State<UseCurrentLocationButton> {
  bool _loading = false;

  Future<void> _tap() async {
    setState(() => _loading = true);
    try {
      final result = await widget.geoLocationService.getCurrentLocation();
      if (mounted) widget.onResult(result.latitude, result.longitude, result.suggestedName);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _loading ? null : _tap,
      child: CustomPaint(
        painter: _DashedRectPainter(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_loading)
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2, color: BrandColors.primary),
                )
              else
                const Icon(Icons.my_location_rounded, size: 18, color: BrandColors.primary),
              const SizedBox(width: AppSpacing.sm),
              Text(
                _loading ? 'Getting location...' : 'Use my current location',
                style: const TextStyle(
                  color: BrandColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedRectPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = BrandColors.primary
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    const r = AppRadius.md;
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(r),
      ));

    const dashLen = 7.0;
    const gapLen = 4.0;

    for (final metric in path.computeMetrics()) {
      double dist = 0;
      bool draw = true;
      while (dist < metric.length) {
        final len = draw ? dashLen : gapLen;
        if (draw) {
          final start = metric.getTangentForOffset(dist)!.position;
          final end = metric.getTangentForOffset(math.min(dist + len, metric.length))!.position;
          canvas.drawLine(start, end, paint);
        }
        dist += len;
        draw = !draw;
      }
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
