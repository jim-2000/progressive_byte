import 'package:flutter/material.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';

class LocationRadiusSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const LocationRadiusSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: BrandColors.primary,
        inactiveTrackColor: BrandColors.primary.withValues(alpha: 0.18),
        thumbColor: BrandColors.primary,
        overlayColor: BrandColors.primary.withValues(alpha: 0.1),
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
      ),
      child: Slider(
        value: value,
        min: 50,
        max: 500,
        divisions: 90,
        onChanged: onChanged,
      ),
    );
  }
}
