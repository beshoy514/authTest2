import 'package:clean_ops/core/di/dependency_injection.dart';
import 'package:clean_ops/core/routing/app_router.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_account_type_card.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_brand_header.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_form_field.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_primary_button.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_screen_shell.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_terms_agreement.dart';
import 'package:clean_ops/features/auth/presentation/view_model/auth_flow_cubit.dart';
import 'package:clean_ops/features/auth/presentation/view_model/auth_flow_state.dart';
import 'package:clean_ops/features/auth/presentation/validation/auth_validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignupView extends StatelessWidget {
  const SignupView({this.accountType = SignupAccountType.citizen, super.key});

  final SignupAccountType accountType;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<AuthFlowCubit>()..selectAccountType(accountType),
    child: _SignupViewBody(accountType: accountType),
  );
}

class _SignupViewBody extends StatefulWidget {
  const _SignupViewBody({required this.accountType});

  final SignupAccountType accountType;

  @override
  State<_SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<_SignupViewBody> {
  final _formKey = GlobalKey<FormState>();
  final _confirmFieldKey = GlobalKey<FormFieldState<String>>();
  final _controllers = <String, TextEditingController>{};
  bool _termsError = false;

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  TextEditingController _controller(String key) =>
      _controllers.putIfAbsent(key, TextEditingController.new);

  List<_SignupField> get _fields => switch (widget.accountType) {
    SignupAccountType.citizen => const [
      _SignupField(
        'Full Name',
        'icon_person.svg',
        emptyMessage: 'Please enter your full name.',
      ),
      _SignupField('Email Address', 'icon_mail.svg', email: true),
      _SignupField('Password', 'icon_lock.svg', password: true),
      _SignupField(
        'Confirm Password',
        'icon_lock.svg',
        password: true,
        confirm: true,
      ),
    ],
    SignupAccountType.operatorCompany => const [
      _SignupField(
        'Company Name',
        'chip_company.svg',
        emptyMessage: 'Please enter your company name.',
      ),
      _SignupField(
        'Service Area',
        'icon_map_pin.svg',
        emptyMessage: 'Please enter your service area.',
      ),
      _SignupField('Contact Phone Number', 'icon_phone.svg', phone: true),
      _SignupField(
        'Manager Name',
        'icon_person.svg',
        emptyMessage: "Please enter the manager's name.",
      ),
      _SignupField('Work Email', 'icon_mail.svg', email: true),
      _SignupField('Password', 'icon_lock.svg', password: true),
      _SignupField(
        'Confirm Password',
        'icon_lock.svg',
        password: true,
        confirm: true,
      ),
    ],
    SignupAccountType.fieldTeamMember => const [
      _SignupField(
        'Full Name',
        'icon_person.svg',
        emptyMessage: 'Please enter your full name.',
      ),
      _SignupField('Email Address', 'icon_mail.svg', email: true),
      _SignupField('Contact Phone Number', 'icon_phone.svg', phone: true),
      _SignupField(
        'Company Code (invite code)',
        'icon_key.svg',
        emptyMessage: 'Please enter your company invite code.',
      ),
      _SignupField('Password', 'icon_lock.svg', password: true),
      _SignupField(
        'Confirm Password',
        'icon_lock.svg',
        password: true,
        confirm: true,
      ),
    ],
  };

  String get _title => switch (widget.accountType) {
    SignupAccountType.citizen => 'Create Your Account',
    SignupAccountType.operatorCompany => 'Set Up Your Company Profile',
    SignupAccountType.fieldTeamMember => 'Complete Your Team Profile',
  };

  String get _subtitle => switch (widget.accountType) {
    SignupAccountType.citizen =>
      'Join our community and be part of the change.',
    SignupAccountType.operatorCompany =>
      'Provide company details to manage cleaning operations.',
    SignupAccountType.fieldTeamMember =>
      'Join an approved company with your invite code.',
  };

  void _continue(AuthFlowState state) {
    final fieldsAreValid = _formKey.currentState?.validate() ?? false;
    if (!state.acceptedTerms) {
      setState(() => _termsError = true);
    }
    if (!fieldsAreValid || !state.acceptedTerms) {
      return;
    }
    final requiresApproval = widget.accountType != SignupAccountType.citizen;
    context.go(
      requiresApproval ? AppRouter.kPendingApprovalView : AppRouter.kLoginView,
    );
  }

  void _openAccountType(SignupAccountType type) {
    final route = switch (type) {
      SignupAccountType.citizen => AppRouter.kCitizenSignupView,
      SignupAccountType.operatorCompany => AppRouter.kOperatorSignupView,
      SignupAccountType.fieldTeamMember => AppRouter.kTeamProfileSignupView,
    };
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthFlowCubit>();
    return AuthScreenShell(
      child: BlocBuilder<AuthFlowCubit, AuthFlowState>(
        builder: (context, state) => Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: widget.accountType == SignupAccountType.fieldTeamMember
                    ? 10
                    : 26,
              ),
              const AuthBrandHeader(),
              SizedBox(
                height: widget.accountType == SignupAccountType.fieldTeamMember
                    ? 12
                    : 26,
              ),
              AuthPageHeading(
                title: _title,
                subtitle: _subtitle,
                compact: true,
                titleFontSize:
                    widget.accountType == SignupAccountType.fieldTeamMember
                    ? 25
                    : null,
                subtitleFontSize:
                    widget.accountType == SignupAccountType.fieldTeamMember
                    ? 13.5
                    : null,
                titleLineHeight:
                    widget.accountType == SignupAccountType.fieldTeamMember
                    ? 1.2
                    : null,
                subtitleSpacing:
                    widget.accountType == SignupAccountType.fieldTeamMember
                    ? 6
                    : null,
                subtitleLineHeight:
                    widget.accountType == SignupAccountType.fieldTeamMember
                    ? 1.2
                    : null,
              ),
              SizedBox(
                height: widget.accountType == SignupAccountType.fieldTeamMember
                    ? 16
                    : 26,
              ),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final type
                        in widget.accountType ==
                                SignupAccountType.fieldTeamMember
                            ? const [
                                SignupAccountType.citizen,
                                SignupAccountType.fieldTeamMember,
                              ]
                            : SignupAccountType.values) ...[
                      if (type == SignupAccountType.fieldTeamMember &&
                          widget.accountType ==
                              SignupAccountType.fieldTeamMember)
                        const Spacer()
                      else if (type != SignupAccountType.citizen)
                        const SizedBox(width: 10),
                      AuthAccountTypeCard(
                        type: type,
                        selected: state.accountType == type,
                        expand:
                            widget.accountType !=
                            SignupAccountType.fieldTeamMember,
                        onTap: () => _openAccountType(type),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(
                height: widget.accountType == SignupAccountType.fieldTeamMember
                    ? 24
                    : 28,
              ),
              for (var index = 0; index < _fields.length; index++) ...[
                AuthFormField(
                  hint: _fields[index].label,
                  iconAsset: _fields[index].icon,
                  controller: _controller(_fields[index].label),
                  fieldKey: _fields[index].confirm ? _confirmFieldKey : null,
                  keyboardType: _fields[index].phone
                      ? TextInputType.phone
                      : TextInputType.text,
                  validator: _fields[index].confirm
                      ? (value) => AuthValidators.matchesPassword(
                          value,
                          _controller('Password').text,
                        )
                      : _fields[index].email
                      ? AuthValidators.email
                      : _fields[index].phone
                      ? AuthValidators.phone
                      : _fields[index].password
                      ? AuthValidators.password
                      : AuthValidators.requiredField(
                          _fields[index].emptyMessage!,
                        ),
                  onChanged: _fields[index].password && !_fields[index].confirm
                      ? (_) {
                          if (_confirmFieldKey
                                  .currentState
                                  ?.hasInteractedByUser ??
                              false) {
                            _confirmFieldKey.currentState?.validate();
                          }
                        }
                      : null,
                  isPassword: _fields[index].password,
                  height: widget.accountType == SignupAccountType.citizen
                      ? 54
                      : 48,
                ),
                if (index != _fields.length - 1)
                  SizedBox(
                    height: widget.accountType == SignupAccountType.citizen
                        ? 10
                        : 8,
                  ),
              ],
              SizedBox(
                height: widget.accountType == SignupAccountType.citizen
                    ? 24
                    : 18,
              ),
              AuthTermsAgreement(
                value: state.acceptedTerms,
                errorText: _termsError && !state.acceptedTerms
                    ? 'Please accept the Terms of Service and Privacy Policy.'
                    : null,
                onChanged: (_) {
                  setState(() => _termsError = false);
                  cubit.toggleTerms();
                },
                fontSize: widget.accountType == SignupAccountType.citizen
                    ? 14
                    : 13,
              ),
              SizedBox(
                height: widget.accountType == SignupAccountType.citizen
                    ? 19
                    : 10,
              ),
              AuthPrimaryButton(
                label: 'Sign Up',
                fontWeight:
                    widget.accountType == SignupAccountType.fieldTeamMember
                    ? FontWeight.w700
                    : FontWeight.w600,
                onPressed: () => _continue(state),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignupField {
  const _SignupField(
    this.label,
    this.icon, {
    this.email = false,
    this.phone = false,
    this.password = false,
    this.confirm = false,
    this.emptyMessage,
  });

  final String label;
  final String icon;
  final bool email;
  final bool phone;
  final bool password;
  final bool confirm;
  final String? emptyMessage;
}
