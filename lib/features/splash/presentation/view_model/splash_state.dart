import 'package:equatable/equatable.dart';

enum SplashDestination { onboarding, login, home }

class SplashState extends Equatable {
  const SplashState({this.destination});

  final SplashDestination? destination;

  bool get isLoading => destination == null;

  @override
  List<Object?> get props => [destination];
}
