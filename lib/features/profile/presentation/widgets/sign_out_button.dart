import 'package:flutter/material.dart';
import 'package:progressive_byte/components/app_outlined_button.dart';

class SignOutButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SignOutButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AppOutlinedButton(
      label: 'Sign out',
      onPressed: onPressed,
      icon: Icons.logout,
      color: Theme.of(context).colorScheme.error,
    );
  }
}
