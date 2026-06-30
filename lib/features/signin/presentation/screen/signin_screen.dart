import 'package:flutter/material.dart';
import 'package:progressive_byte/features/signin/presentation/widgets/signin_form.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';
import 'package:progressive_byte/shared/widgets/auth_header.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xl),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthHeader(title: 'Welcome back', subtitle: 'Sign in to your team on FieldTrack'),
              SizedBox(height: AppSpacing.xl),
              SigninForm(),
            ],
          ),
        ),
      ),
    );
  }
}
