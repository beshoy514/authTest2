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

class TeamProfileSignupView extends StatelessWidget {
  const TeamProfileSignupView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        getIt<AuthFlowCubit>()
          ..selectAccountType(SignupAccountType.cleaningTeam),
    child: const _TeamProfileSignupBody(),
  );
}

class _TeamProfileSignupBody extends StatefulWidget {
  const _TeamProfileSignupBody();

  @override
  State<_TeamProfileSignupBody> createState() => _TeamProfileSignupBodyState();
}

class _TeamProfileSignupBodyState extends State<_TeamProfileSignupBody> {
  final _formKey = GlobalKey<FormState>();
  final _teamName = TextEditingController();
  final _workerId = TextEditingController();
  final _phone = TextEditingController();
  final _supervisor = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();

  @override
  void dispose() {
    _teamName.dispose();
    _workerId.dispose();
    _phone.dispose();
    _supervisor.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Required' : null;

  void _submit(AuthFlowState state) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!state.acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please accept the Terms of Service and Privacy Policy.',
          ),
        ),
      );
      return;
    }
    context.go(AppRouter.kHomeView);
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
              const SizedBox(height: 4),
              const AuthBrandHeader(),
              SizedBox(height: width * .05),
              const AuthPageHeading(
                title: 'Complete Your Team Profile',
                subtitle:
                    'Provide details to receive and manage cleaning tasks.',
                compact: true,
              ),
              SizedBox(height: width * .035),
              Row(
                children: [
                  AuthAccountTypeCard(
                    type: SignupAccountType.citizen,
                    selected: state.accountType == SignupAccountType.citizen,
                    onTap: () => context.go(AppRouter.kSignupView),
                  ),
                  const SizedBox(width: 12),
                  AuthAccountTypeCard(
                    type: SignupAccountType.cleaningTeam,
                    selected:
                        state.accountType == SignupAccountType.cleaningTeam,
                    onTap: () =>
                        cubit.selectAccountType(SignupAccountType.cleaningTeam),
                  ),
                ],
              ),
              const SizedBox(height: 11),
              AuthFormField(
                hint: 'Team/Crew Name',
                icon: Icons.groups_outlined,
                controller: _teamName,
                validator: _required,
              ),
              const SizedBox(height: 9),
              AuthFormField(
                hint: 'Assigned Worker ID/Badge Number',
                icon: Icons.person_outline,
                controller: _workerId,
                validator: _required,
              ),
              const SizedBox(height: 9),
              AuthFormField(
                hint: 'Assigned Contact Phone Number',
                icon: Icons.phone_outlined,
                controller: _phone,
                keyboardType: TextInputType.phone,
                validator: _required,
              ),
              const SizedBox(height: 9),
              AuthFormField(
                hint: 'Supervisor/Manager Name',
                icon: Icons.person_outline,
                controller: _supervisor,
                validator: _required,
              ),
              const SizedBox(height: 9),
              AuthFormField(
                hint: 'Email Address',
                icon: Icons.mail_outline,
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                validator: _required,
              ),
              const SizedBox(height: 9),
              AuthFormField(
                hint: 'Password',
                icon: Icons.lock_outline,
                controller: _password,
                validator: _required,
                isPassword: true,
              ),
              const SizedBox(height: 9),
              AuthFormField(
                hint: 'Confirm Password',
                icon: Icons.lock_outline,
                controller: _confirmPassword,
                isPassword: true,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Required';
                  if (value != _password.text) return 'Passwords do not match';
                  return null;
                },
              ),
              const SizedBox(height: 13),
              AuthTermsAgreement(
                value: state.acceptedTerms,
                onChanged: (_) => cubit.toggleTerms(),
              ),
              const SizedBox(height: 12),
              AuthPrimaryButton(
                label: 'Sign Up',
                onPressed: () => _submit(state),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
