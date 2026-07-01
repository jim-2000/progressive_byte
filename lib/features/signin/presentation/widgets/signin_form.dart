import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:progressive_byte/components/app_button.dart';
import 'package:progressive_byte/components/app_text_field.dart';
import 'package:progressive_byte/core/utils/validators.dart';
import 'package:progressive_byte/router/route_helper.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class SigninForm extends StatefulWidget {
  const SigninForm({super.key});

  @override
  State<SigninForm> createState() => _SigninFormState();
}

class _SigninFormState extends State<SigninForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) context.goNamed(RouteHelper.dashboardScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(label: 'Email', hint: 'john.doe@example.com', controller: _emailController, prefixIcon: Icons.mail_outline, keyboardType: TextInputType.emailAddress, validator: Validators.email),
          const SizedBox(height: AppSpacing.md),
          AppTextField(label: 'Password', hint: 'Enter your password', controller: _passwordController, prefixIcon: Icons.lock_outline, isPassword: true, textInputAction: TextInputAction.done, validator: Validators.password),
          const SizedBox(height: AppSpacing.lg),
          AppButton(label: 'Sign in', onPressed: _submit, isLoading: _isLoading),
          const SizedBox(height: AppSpacing.md),
          const _SignupLink(),
        ],
      ),
    );
  }
}

class _SignupLink extends StatelessWidget {
  const _SignupLink();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Don't have an account? ", style: Theme.of(context).textTheme.bodyMedium),
        GestureDetector(
          onTap: () => context.goNamed(RouteHelper.signupScreen),
          child: const Text('Register', style: TextStyle(color: BrandColors.primary, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}
