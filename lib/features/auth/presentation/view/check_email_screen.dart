import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/core/routing/app_router.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_brand_header.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_primary_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_recovery_status_icon.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/recovery_screen_shell.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CheckEmailView extends StatelessWidget {
  const CheckEmailView({super.key});

  @override
  Widget build(BuildContext context) => RecoveryScreenShell(
    onBack: () => context.go(AppRouter.kForgotPasswordView),
    bottom: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Didn't receive the email? ",
          style: TextStyle(color: AppColors.authMuted, fontSize: 14),
        ),
        GestureDetector(
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Reset link sent again.')),
          ),
          child: const Text(
            'Resend',
            style: TextStyle(
              color: AppColors.orange,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
    child: Column(
      children: [
        const AuthBrandHeader(),
        const Spacer(),
        const AuthRecoveryStatusIcon(
          assetPath: 'assets/images/figma/icon_mail_circle.svg',
          backgroundColor: Color(0xFFFFF4E9),
          borderColor: AppColors.orange,
        ),
        const SizedBox(height: 20),
        const AuthPageHeading(
          title: 'Check your email',
          subtitle:
              "We've sent a password reset link to your\nemail. Open it to choose a new password.",
        ),
        const SizedBox(height: 28),
        AuthPrimaryButton(
          label: 'Back to Log In',
          onPressed: () => context.go(AppRouter.kLoginView),
        ),
        const Spacer(),
      ],
    ),
  );
}
