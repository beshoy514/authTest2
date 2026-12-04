import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/core/routing/app_router.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_brand_header.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_primary_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_recovery_status_icon.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/recovery_screen_shell.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PasswordUpdatedView extends StatelessWidget {
  const PasswordUpdatedView({super.key});

  @override
  Widget build(BuildContext context) => RecoveryScreenShell(
    onBack: () => context.go(AppRouter.kLoginView),
    child: Column(
      children: [
        const AuthBrandHeader(),
        const Spacer(),
        const AuthRecoveryStatusIcon(
          assetPath: 'assets/images/figma/icon_success.svg',
          backgroundColor: Color(0xFFEAF6EC),
          borderColor: AppColors.green,
          iconPadding: 28,
        ),
        const SizedBox(height: 22),
        const AuthPageHeading(
          title: 'Password updated',
          subtitle:
              'Your password has been changed. You can\nnow log in with your new password.',
        ),
        const SizedBox(height: 54),
        AuthPrimaryButton(
          label: 'Log In',
          onPressed: () => context.go(AppRouter.kLoginView),
        ),
        const Spacer(),
      ],
    ),
  );
}
