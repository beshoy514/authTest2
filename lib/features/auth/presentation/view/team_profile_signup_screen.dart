import 'package:clean_ops/features/auth/presentation/view/signup_screen.dart';
import 'package:clean_ops/features/auth/presentation/view_model/auth_flow_state.dart';
import 'package:flutter/material.dart';

class TeamProfileSignupView extends StatelessWidget {
  const TeamProfileSignupView({super.key});

  @override
  Widget build(BuildContext context) =>
      const SignupView(accountType: SignupAccountType.fieldTeamMember);
}
