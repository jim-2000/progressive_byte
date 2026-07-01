import 'package:flutter/material.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class SignOutButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SignOutButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(foregroundColor: error, side: BorderSide(color: error), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.logout, size: 18, color: error),
          const SizedBox(width: AppSpacing.xs),
          const Text('Sign out'),
        ],
      ),
    );
  }
}
