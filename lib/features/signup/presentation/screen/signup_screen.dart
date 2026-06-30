import 'package:flutter/material.dart';
import 'package:progressive_byte/features/signup/presentation/widgets/signup_form.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';
import 'package:progressive_byte/shared/widgets/auth_header.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xl),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthHeader(title: 'Create your account', subtitle: 'Join your team on FieldTrack'),
              SizedBox(height: AppSpacing.xl),
              SignupForm(),
            ],
          ),
        ),
      ),
    );
  }
}
