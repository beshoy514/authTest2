import 'package:clean_ops/features/auth/presentation/view_model/auth_flow_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthFlowCubit extends Cubit<AuthFlowState> {
  AuthFlowCubit() : super(const AuthFlowState());

  void selectAccountType(SignupAccountType type) =>
      emit(state.copyWith(accountType: type));

  void toggleTerms() =>
      emit(state.copyWith(acceptedTerms: !state.acceptedTerms));
}
