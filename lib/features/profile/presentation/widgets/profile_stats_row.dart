import 'package:flutter/material.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class ProfileStatsRow extends StatelessWidget {
  final String tasksDone;
  final String activeLocations;

  const ProfileStatsRow({super.key, required this.tasksDone, required this.activeLocations});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _StatCard(value: tasksDone, label: 'Tasks done today')),
        const SizedBox(width: AppSpacing.md),
        Expanded(child: _StatCard(value: activeLocations, label: 'Active locations')),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
