import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_dimens.dart';

enum PillStatus { completed, pending }

/// Reusable status pill for the tasks and sync screens
/// (Completed = brand teal, Pending = amber).
class StatusPill extends StatelessWidget {
  final PillStatus status;
  const StatusPill(this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final completed = status == PillStatus.completed;

    final color = completed
        ? BrandColors.primary
        : (isLight ? LightColors.warning : DarkColors.warning);
    final label = completed ? 'Completed' : 'Pending';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        style:
            TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
