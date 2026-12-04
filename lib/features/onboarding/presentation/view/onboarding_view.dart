import 'package:clean_ops/core/routing/app_router.dart';
import 'package:clean_ops/core/di/dependency_injection.dart';
import 'package:clean_ops/features/onboarding/presentation/view/widgets/onboarding_view_body.dart';
import 'package:clean_ops/features/onboarding/presentation/view_model/onboarding_cubit.dart';
import 'package:clean_ops/features/onboarding/presentation/view_model/onboarding_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(getIt()),
      child: BlocListener<OnboardingCubit, OnboardingState>(
        listenWhen: (previous, current) =>
            !previous.completed && current.completed,
        listener: (context, state) => context.go(AppRouter.kLoginView),
        child: const OnboardingViewBody(),
      ),
    );
  }
}
