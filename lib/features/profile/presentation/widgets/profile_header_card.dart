import 'package:flutter/material.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class ProfileHeaderCard extends StatelessWidget {
  final String name;
  final String email;
  final String role;

  const ProfileHeaderCard({super.key, required this.name, required this.email, required this.role});

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.take(2).map((p) => p.isNotEmpty ? p[0] : '').join().toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: BrandColors.primary.withValues(alpha: 0.12),
              child: Text(_initials, style: const TextStyle(color: BrandColors.primary, fontWeight: FontWeight.w700, fontSize: 20)),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xs),
            Text(email, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: AppSpacing.sm),
            _RoleBadge(role: role),
          ],
        ),
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final String role;
  const _RoleBadge({required this.role});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
      decoration: BoxDecoration(color: BrandColors.primary.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(AppRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.shield_outlined, size: 12, color: BrandColors.primary),
          const SizedBox(width: 4),
          Text(role, style: const TextStyle(color: BrandColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
