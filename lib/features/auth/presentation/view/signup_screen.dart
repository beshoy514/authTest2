import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/core/di/dependency_injection.dart';
import 'package:clean_ops/core/routing/app_route_configuration.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_account_type_card.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_brand_header.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_form_field.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_primary_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_screen_shell.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_terms_agreement.dart';
import 'package:clean_ops/features/auth/presentation/view_model/auth_flow_cubit.dart';
import 'package:clean_ops/features/auth/presentation/view_model/auth_flow_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<AuthFlowCubit>(),
    child: const _SignupViewBody(),
  );
}

class _SignupViewBody extends StatefulWidget {
  const _SignupViewBody();

  @override
  State<_SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<_SignupViewBody> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  String? _required(String? value) => value == null || value.trim().isEmpty ? 'Required' : null;

  void _continue(AuthFlowState state) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!state.acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please accept the Terms of Service and Privacy Policy.')));
      return;
    }
    if (state.accountType == SignupAccountType.cleaningTeam) {
      context.push(AppRouter.kTeamProfileSignupView);
    } else {
      context.go(AppRouter.kHomeView);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthFlowCubit>();
    final width = MediaQuery.sizeOf(context).width;
    return AuthScreenShell(
      child: BlocBuilder<AuthFlowCubit, AuthFlowState>(
        builder: (context, state) => Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              const AuthBrandHeader(),
              SizedBox(height: width * .035),
              const AuthPageHeading(
                title: 'Create Your Account',
                subtitle: 'Join our community and be part\nof the change.',
              ),
              SizedBox(height: width * .05),
              Row(children: [
                AuthAccountTypeCard(
                  type: SignupAccountType.citizen,
                  selected: state.accountType == SignupAccountType.citizen,
                  onTap: () => cubit.selectAccountType(SignupAccountType.citizen),
                ),
                const SizedBox(width: 12),
                AuthAccountTypeCard(
                  type: SignupAccountType.cleaningTeam,
                  selected: state.accountType == SignupAccountType.cleaningTeam,
                  onTap: () => context.push(AppRouter.kTeamProfileSignupView),
                ),
              ]),
              const SizedBox(height: 14),
              AuthFormField(hint: 'Email Address', icon: Icons.mail_outline, controller: _email, keyboardType: TextInputType.emailAddress, validator: _required),
              const SizedBox(height: 12),
              AuthFormField(hint: 'Password', icon: Icons.lock_outline, controller: _password, validator: _required, isPassword: true),
              const SizedBox(height: 12),
              AuthFormField(hint: 'Confirm Password', icon: Icons.lock_outline, controller: _confirmPassword, isPassword: true, validator: (value) {
                if (value == null || value.isEmpty) return 'Required';
                if (value != _password.text) return 'Passwords do not match';
                return null;
              }),
              const SizedBox(height: 16),
              AuthTermsAgreement(value: state.acceptedTerms, onChanged: (_) => cubit.toggleTerms()),
              const SizedBox(height: 17),
              AuthPrimaryButton(label: 'Sign Up', onPressed: () => _continue(state)),
              const SizedBox(height: 16),
              Center(child: GestureDetector(
                onTap: () => context.pop(),
                child: const Text('Already have an account? Log In', style: TextStyle(color: AppColors.authMuted, fontSize: 11)),
              )),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
