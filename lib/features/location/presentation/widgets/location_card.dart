import 'package:flutter/material.dart';
import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class LocationCard extends StatelessWidget {
  final LocationEntity location;
  final VoidCallback onTap;

  const LocationCard({super.key, required this.location, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isLight ? LightColors.card : DarkColors.card,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: isLight ? LightColors.border : DarkColors.border, width: 1.5),
        ),
        child: Row(
          children: [
            _LocationIcon(isActive: location.isActive, isLight: isLight),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(location.name, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Icon(Icons.radio_button_checked_outlined, size: 11, color: isLight ? LightColors.grey : DarkColors.grey),
                      const SizedBox(width: 3),
                      Text(location.coordinatesLabel, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Text(
                        '${location.radiusMeters} m radius',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _StatusBadge(isActive: location.isActive, isLight: isLight),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: isLight ? LightColors.grey : DarkColors.grey),
          ],
        ),
      ),
    );
  }
}

class _LocationIcon extends StatelessWidget {
  final bool isActive;
  final bool isLight;
  const _LocationIcon({required this.isActive, required this.isLight});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: isActive
            ? BrandColors.primary.withValues(alpha: 0.12)
            : (isLight ? LightColors.surfaceAlt : DarkColors.surfaceAlt),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Icon(
        Icons.location_on_rounded,
        size: 22,
        color: isActive
            ? BrandColors.primary
            : (isLight ? LightColors.textSecondary : DarkColors.textSecondary),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool isActive;
  final bool isLight;
  const _StatusBadge({required this.isActive, required this.isLight});

  @override
  Widget build(BuildContext context) {
    final color = isActive
        ? (isLight ? LightColors.success : DarkColors.success)
        : (isLight ? LightColors.grey : DarkColors.grey);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        isActive ? 'Active' : 'Inactive',
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }
}
