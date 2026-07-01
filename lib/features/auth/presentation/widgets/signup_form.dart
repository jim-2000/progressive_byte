import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:progressive_byte/components/app_button.dart';
import 'package:progressive_byte/components/app_text_field.dart';
import 'package:progressive_byte/core/utils/validators.dart';
import 'package:progressive_byte/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:progressive_byte/router/route_helper.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
          SignupSubmitted(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          context.goNamed(RouteHelper.dashboardScreen);
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.message ?? 'Sign up failed'),
                backgroundColor: Colors.red.shade700,
              ),
            );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: 'Full name',
                hint: 'John Doe',
                controller: _nameController,
                prefixIcon: Icons.person_outline,
                validator: Validators.fullName,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: 'Email',
                hint: 'john.doe@example.com',
                controller: _emailController,
                prefixIcon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: 'Password',
                hint: 'Create a password',
                controller: _passwordController,
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                textInputAction: TextInputAction.done,
                validator: Validators.password,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(label: 'Create account', onPressed: _submit, isLoading: isLoading),
              const SizedBox(height: AppSpacing.md),
              const _SigninLink(),
            ],
          ),
        );
      },
    );
  }
}

class _SigninLink extends StatelessWidget {
  const _SigninLink();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Already have an account? ', style: Theme.of(context).textTheme.bodySmall),
        GestureDetector(
          onTap: () => context.goNamed(RouteHelper.signinScreen),
          child: const Text('Sign in', style: TextStyle(color: BrandColors.primary, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}
