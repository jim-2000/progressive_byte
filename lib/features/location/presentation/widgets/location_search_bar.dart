import 'package:flutter/material.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';

class LocationSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const LocationSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search locations',
        prefixIcon: Icon(Icons.search_rounded, size: 20, color: isLight ? LightColors.grey : DarkColors.grey),
        fillColor: Theme.of(context).cardColor,
      ),
    );
  }
}
