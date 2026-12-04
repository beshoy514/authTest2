import 'package:clean_ops/core/routing/app_router.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_brand_header.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_form_field.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_login_options_row.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_primary_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_signup_prompt.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_screen_shell.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_social_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_social_sign_in_divider.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_status_banner.dart';
import 'package:clean_ops/features/auth/presentation/validation/auth_validators.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginView extends StatefulWidget {
  const LoginView({this.notice, super.key});

  final LoginNotice? notice;

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _identityController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _identityController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      if (widget.notice == LoginNotice.pending) {
        context.go(AppRouter.kPendingApprovalView);
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Authentication is not connected yet.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return AuthScreenShell(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: (width * .067).clamp(24, 30).toDouble()),
            const AuthBrandHeader(),
            SizedBox(height: (width * .077).clamp(28, 34).toDouble()),
            const AuthPageHeading(
              title: 'Welcome Back',
              subtitle:
                  'Your next step toward a cleaner\ncommunity starts here.',
            ),
            if (widget.notice != null) ...[
              const SizedBox(height: 18),
              AuthStatusBanner(
                notice: widget.notice!,
                onTap: widget.notice == LoginNotice.pending
                    ? () => context.go(AppRouter.kPendingApprovalView)
                    : null,
              ),
            ],
            const SizedBox(height: 32),
            AuthFormField(
              hint: 'Email',
              iconAsset: 'icon_mail.svg',
              height: 54,
              controller: _identityController,
              keyboardType: TextInputType.text,
              validator: AuthValidators.email,
            ),
            const SizedBox(height: 14),
            AuthFormField(
              hint: 'Password',
              iconAsset: 'icon_lock.svg',
              height: 54,
              controller: _passwordController,
              validator: AuthValidators.requiredField(
                'Please enter your password.',
              ),
              isPassword: true,
            ),
            const SizedBox(height: 26),
            AuthLoginOptionsRow(
              rememberMe: _rememberMe,
              onRememberChanged: (value) =>
                  setState(() => _rememberMe = value ?? false),
              onForgotPassword: () =>
                  context.push(AppRouter.kForgotPasswordView),
            ),
            const SizedBox(height: 24),
            AuthPrimaryButton(label: 'Log In', onPressed: _submit),
            const SizedBox(height: 26),
            const AuthSocialSignInDivider(),
            const SizedBox(height: 18),
            AuthSocialButton(
              provider: 'Google',
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Google sign-in is not connected yet.'),
                ),
              ),
            ),
            const SizedBox(height: 24),
            AuthSignupPrompt(
              onTap: () => context.push(AppRouter.kRoleSelectionView),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
