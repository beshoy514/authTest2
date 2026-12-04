import 'package:clean_ops/features/onboarding/presentation/view/onboarding_view.dart';
import 'package:clean_ops/features/auth/presentation/view/login_screen.dart';
import 'package:clean_ops/features/auth/presentation/view/check_email_screen.dart';
import 'package:clean_ops/features/auth/presentation/view/forgot_password_screen.dart';
import 'package:clean_ops/features/auth/presentation/view/password_updated_screen.dart';
import 'package:clean_ops/features/auth/presentation/view/pending_approval_screen.dart';
import 'package:clean_ops/features/auth/presentation/view/role_selection_screen.dart';
import 'package:clean_ops/features/auth/presentation/view/reset_password_screen.dart';
import 'package:clean_ops/features/auth/presentation/view/signup_screen.dart';
import 'package:clean_ops/features/auth/presentation/view/team_profile_signup_screen.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_status_banner.dart';
import 'package:clean_ops/features/auth/presentation/view_model/auth_flow_state.dart';
import 'package:clean_ops/features/splash/presentation/view/splash_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const kOnboardingView = '/onboarding';
  static const kLoginView = '/login';
  static const kLoginRejectedView = '/login/rejected';
  static const kLoginPendingView = '/login/pending';
  static const kPendingApprovalView = '/application-pending';
  static const kRoleSelectionView = '/choose-role';
  static const kSignupView = '/signup';
  static const kCitizenSignupView = kSignupView;
  static const kOperatorSignupView = '/signup/operator';
  static const kTeamProfileSignupView = '/signup/team-profile';
  static const kForgotPasswordView = '/forgot-password';
  static const kCheckEmailView = '/forgot-password/check-email';
  static const kResetPasswordView = '/reset-password';
  static const kPasswordUpdatedView = '/password-updated';

  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashView()),
      GoRoute(
        path: kOnboardingView,
        builder: (context, state) => const OnboardingView(),
      ),
      GoRoute(path: kLoginView, builder: (context, state) => const LoginView()),
      GoRoute(
        path: kLoginRejectedView,
        builder: (context, state) =>
            const LoginView(notice: LoginNotice.rejected),
      ),
      GoRoute(
        path: kLoginPendingView,
        builder: (context, state) =>
            const LoginView(notice: LoginNotice.pending),
      ),
      GoRoute(
        path: kPendingApprovalView,
        builder: (context, state) => const PendingApprovalView(),
      ),
      GoRoute(
        path: kRoleSelectionView,
        builder: (context, state) => const AuthRoleSelectionView(),
      ),
      GoRoute(
        path: kSignupView,
        builder: (context, state) => const SignupView(),
      ),
      GoRoute(
        path: kOperatorSignupView,
        builder: (context, state) =>
            const SignupView(accountType: SignupAccountType.operatorCompany),
      ),
      GoRoute(
        path: kTeamProfileSignupView,
        builder: (context, state) => const TeamProfileSignupView(),
      ),
      GoRoute(
        path: kForgotPasswordView,
        builder: (context, state) => const ForgotPasswordView(),
      ),
      GoRoute(
        path: kCheckEmailView,
        builder: (context, state) => const CheckEmailView(),
      ),
      GoRoute(
        path: kResetPasswordView,
        builder: (context, state) => const ResetPasswordView(),
      ),
      GoRoute(
        path: kPasswordUpdatedView,
        builder: (context, state) => const PasswordUpdatedView(),
      ),
    ],
  );
}
