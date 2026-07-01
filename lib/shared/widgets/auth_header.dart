import 'package:flutter/material.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

/// Shared logo + title + subtitle header for the auth screens.
class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(color: BrandColors.primary, borderRadius: BorderRadius.circular(AppRadius.lg)),
          child: const Icon(Icons.location_on, color: Colors.white, size: 32),
        ),
        const SizedBox(height: AppSpacing.md),
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.5),
            children: [
              TextSpan(text: 'Field', style: TextStyle(color: Theme.of(context).colorScheme.onSurface)),
              const TextSpan(text: 'Track', style: TextStyle(color: BrandColors.primary)),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(title, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.xs),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
      ],
    );
  }
}
