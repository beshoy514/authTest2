import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/core/routing/app_router.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_primary_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_screen_shell.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PendingApprovalView extends StatelessWidget {
  const PendingApprovalView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return AuthScreenShell(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: (width * .055).clamp(20, 42).toDouble()),
              const _PendingApprovalIllustration(),
              SizedBox(height: (width * .075).clamp(24, 34).toDouble()),
              const Text(
                'Application Pending\nApproval',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 22,
                  height: 1.1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'We have received your application. Our team will review it and you will be able to log in once it is approved.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.authMuted,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 18),
              const _ApprovalProgressCard(),
              const SizedBox(height: 38),
              AuthPrimaryButton(
                label: 'Back to Login',
                onPressed: () => context.go(AppRouter.kLoginPendingView),
              ),
              SizedBox(height: (width * .04).clamp(16, 28).toDouble()),
            ],
          ),
        ),
      ),
    );
  }
}

class _PendingApprovalIllustration extends StatelessWidget {
  const _PendingApprovalIllustration();

  @override
  Widget build(BuildContext context) => Container(
    width: 144,
    height: 144,
    decoration: const BoxDecoration(
      color: Color(0xFFFFE9D5),
      shape: BoxShape.circle,
    ),
    child: Center(
      child: Container(
        width: 112,
        height: 112,
        decoration: const BoxDecoration(
          color: Color(0xFFFFD3A9),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.orange,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.orange.withValues(alpha: .3),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(
              Icons.hourglass_empty_rounded,
              color: AppColors.white,
              size: 38,
            ),
          ),
        ),
      ),
    ),
  );
}

class _ApprovalProgressCard extends StatelessWidget {
  const _ApprovalProgressCard();

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Color(0x14213858),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What happens next',
          style: TextStyle(
            color: AppColors.navy,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 12),
        _ApprovalStep(label: 'Application received', completed: true),
        SizedBox(height: 9),
        _ApprovalStep(label: 'Under review by CleanOps'),
        SizedBox(height: 9),
        _ApprovalStep(label: 'Approved: you can log in'),
      ],
    ),
  );
}

class _ApprovalStep extends StatelessWidget {
  const _ApprovalStep({required this.label, this.completed = false});

  final String label;
  final bool completed;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(
        completed ? Icons.check_circle : Icons.circle,
        color: completed ? AppColors.green : const Color(0xFFE6E9EE),
        size: 16,
      ),
      const SizedBox(width: 9),
      Expanded(
        child: Text(
          label,
          style: TextStyle(
            color: completed ? AppColors.navy : AppColors.authMuted,
            fontSize: 11,
            fontWeight: completed ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    ],
  );
}
