import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/core/routing/app_router.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_back_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_role_selection_card.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_screen_shell.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthRoleSelectionView extends StatelessWidget {
  const AuthRoleSelectionView({super.key});

  @override
  Widget build(BuildContext context) => AuthScreenShell(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            AuthBackButton(onPressed: () => context.pop()),
            const Expanded(
              child: Text(
                'Choose your role',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 48),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          'Pick how you will use CleanOps. You can always sign in later.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.authMuted,
            fontSize: 14,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 28),
        AuthRoleSelectionCard(
          title: 'Citizen',
          description: 'Report street waste immediately',
          iconAsset: 'assets/images/figma/role_citizen.svg',
          onTap: () => context.push(AppRouter.kCitizenSignupView),
        ),
        const SizedBox(height: 18),
        AuthRoleSelectionCard(
          title: 'Operator / Cleaning Company',
          description: 'Manage dispatch & teams',
          iconAsset: 'assets/images/figma/role_company.svg',
          requiresApproval: true,
          iconBackground: const Color(0xFFFFE9D7),
          iconColor: AppColors.orange,
          onTap: () => context.push(AppRouter.kOperatorSignupView),
        ),
        const SizedBox(height: 18),
        AuthRoleSelectionCard(
          title: 'Field Team Member',
          description: 'Join an approved company',
          iconAsset: 'assets/images/figma/role_field_team.svg',
          requiresApproval: true,
          iconBackground: const Color(0xFFFFE9D7),
          iconColor: AppColors.orange,
          onTap: () => context.push(AppRouter.kTeamProfileSignupView),
        ),
      ],
    ),
  );
}
