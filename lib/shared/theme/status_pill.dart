import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_dimens.dart';

/// Reusable status pill for the tasks and sync screens
/// (Completed = brand teal, Pending = amber).
class StatusPill extends StatelessWidget {
  final Color color;
  final String label;
  const StatusPill(this.color, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w600),
      ),
    );
  }
}
