import 'package:equatable/equatable.dart';

enum SignupAccountType { citizen, operatorCompany, fieldTeamMember }

class AuthFlowState extends Equatable {
  const AuthFlowState({
    this.accountType = SignupAccountType.citizen,
    this.acceptedTerms = false,
  });

  final SignupAccountType accountType;
  final bool acceptedTerms;

  AuthFlowState copyWith({
    SignupAccountType? accountType,
    bool? acceptedTerms,
  }) => AuthFlowState(
    accountType: accountType ?? this.accountType,
    acceptedTerms: acceptedTerms ?? this.acceptedTerms,
  );

  @override
  List<Object> get props => [accountType, acceptedTerms];
}
