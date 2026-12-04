import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/core/routing/app_router.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_brand_header.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_form_field.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_primary_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/recovery_screen_shell.dart';
import 'package:clean_ops/features/auth/presentation/validation/auth_validators.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RecoveryScreenShell(
    onBack: () =>
        context.canPop() ? context.pop() : context.go(AppRouter.kLoginView),
    bottom: TextButton(
      onPressed: () => context.go(AppRouter.kLoginView),
      child: const Text(
        'Back to Log In',
        style: TextStyle(color: AppColors.orange, fontSize: 14),
      ),
    ),
    child: Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AuthBrandHeader(),
          const SizedBox(height: 22),
          const AuthPageHeading(
            title: 'Forgot Password?',
            subtitle:
                "Enter the email linked to your account and\nwe'll send you a link to reset your password.",
          ),
          const SizedBox(height: 42),
          AuthFormField(
            hint: 'Email',
            iconAsset: 'icon_mail.svg',
            controller: _emailController,
            keyboardType: TextInputType.text,
            validator: AuthValidators.email,
          ),
          const SizedBox(height: 28),
          AuthPrimaryButton(
            label: 'Send Reset Link',
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                context.go(AppRouter.kCheckEmailView);
              }
            },
          ),
        ],
      ),
    ),
  );
}
