import 'package:clean_ops/core/routing/app_router.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_brand_header.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_form_field.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_primary_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/recovery_screen_shell.dart';
import 'package:clean_ops/features/auth/presentation/validation/auth_validators.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _confirmFieldKey = GlobalKey<FormFieldState<String>>();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RecoveryScreenShell(
    onBack: () =>
        context.canPop() ? context.pop() : context.go(AppRouter.kLoginView),
    child: Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AuthBrandHeader(),
          const SizedBox(height: 22),
          const AuthPageHeading(
            title: 'Reset Password',
            subtitle: 'Create a new password for your account.',
          ),
          const SizedBox(height: 64),
          AuthFormField(
            hint: 'New Password',
            iconAsset: 'icon_lock.svg',
            controller: _passwordController,
            validator: AuthValidators.password,
            onChanged: (_) {
              if (_confirmFieldKey.currentState?.hasInteractedByUser ?? false) {
                _confirmFieldKey.currentState?.validate();
              }
            },
            isPassword: true,
          ),
          const SizedBox(height: 14),
          AuthFormField(
            hint: 'Confirm New Password',
            iconAsset: 'icon_lock.svg',
            controller: _confirmController,
            fieldKey: _confirmFieldKey,
            validator: (value) =>
                AuthValidators.matchesPassword(value, _passwordController.text),
            isPassword: true,
          ),
          const SizedBox(height: 32),
          AuthPrimaryButton(
            label: 'Reset Password',
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                context.go(AppRouter.kPasswordUpdatedView);
              }
            },
          ),
        ],
      ),
    ),
  );
}
