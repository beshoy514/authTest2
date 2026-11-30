import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/core/routing/app_route_configuration.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_brand_header.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_form_field.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_primary_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_screen_shell.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_social_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _identityController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = true;

  @override
  void dispose() {
    _identityController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Required' : null;

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.go(AppRouter.kHomeView);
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
            const SizedBox(height: 14),
            const AuthBrandHeader(),
            SizedBox(height: width * .045),
            const AuthPageHeading(
              title: 'Welcome Back',
              subtitle: 'Your next step toward a cleaner\ncommunity starts here.',
            ),
            SizedBox(height: width * .075),
            AuthFormField(
              hint: 'Email or Phone Number',
              icon: Icons.mail_outline,
              controller: _identityController,
              validator: _required,
            ),
            const SizedBox(height: 13),
            AuthFormField(
              hint: 'Password',
              icon: Icons.lock_outline,
              controller: _passwordController,
              validator: _required,
              isPassword: true,
            ),
            const SizedBox(height: 13),
            Row(
              children: [
                SizedBox(
                  width: 23,
                  height: 23,
                  child: Checkbox(
                    value: _rememberMe,
                    onChanged: (value) => setState(() => _rememberMe = value ?? false),
                    activeColor: AppColors.orange,
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  ),
                ),
                const SizedBox(width: 5),
                const Text('Remember Me', style: TextStyle(color: AppColors.authMuted, fontSize: 11)),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                  child: const Text('Forgot Password?', style: TextStyle(color: AppColors.orange, fontSize: 11, decoration: TextDecoration.underline)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            AuthPrimaryButton(label: 'Log In', onPressed: _submit),
            const SizedBox(height: 20),
            Row(children: [
              const Expanded(child: Divider(color: Color(0xFFE0E5EC))),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text('Or continue with', style: TextStyle(color: AppColors.authMuted, fontSize: (width * .031).clamp(11, 13).toDouble())),
              ),
              const Expanded(child: Divider(color: Color(0xFFE0E5EC))),
            ]),
            const SizedBox(height: 12),
            AuthSocialButton(provider: 'Google', onPressed: () {}),
            const SizedBox(height: 9),
            AuthSocialButton(provider: 'Microsoft', onPressed: () {}),
            const SizedBox(height: 20),
            Center(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text("Don't have an account? ", style: TextStyle(color: AppColors.authMuted, fontSize: 11)),
                  GestureDetector(
                    onTap: () => context.push(AppRouter.kSignupView),
                    child: const Text('Sign Up →', style: TextStyle(color: AppColors.orange, fontSize: 11, fontWeight: FontWeight.w600, decoration: TextDecoration.underline)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
