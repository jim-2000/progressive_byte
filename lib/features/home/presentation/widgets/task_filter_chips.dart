import 'package:flutter/material.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class TaskFilterChips extends StatelessWidget {
  const TaskFilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Chip(label: 'All', filter: () {}, selected: true),
        const SizedBox(width: AppSpacing.sm),
        _Chip(label: 'Pending', filter: () {}, selected: false),
        const SizedBox(width: AppSpacing.sm),
        _Chip(label: 'Completed', filter: () {}, selected: false),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Function filter;
  final bool selected;

  const _Chip({required this.label, required this.filter, required this.selected});

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return GestureDetector(
      onTap: () => filter(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: selected ? BrandColors.primary : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: selected ? null : Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 13, color: isLight ? (selected ? Colors.white : LightColors.grey) : (selected ? Colors.black : DarkColors.grey)),
        ),
      ),
    );
  }
}
