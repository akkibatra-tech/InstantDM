import 'package:go_router/go_router.dart';
import '../../features/main_shell_view.dart';
import '../../features/auth/presentation/views/login_view.dart';
import '../../features/auth/presentation/views/signup_view.dart';
import '../../features/presentation/presentation/views/presentation_list_view.dart';
import '../../features/realtime_session/presentation/views/presenter_hud_view.dart';
import '../../features/realtime_session/presentation/views/audience_join_view.dart';

abstract class AppRoutes {
  static const String initial = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String dashboard = '/dashboard';
  static const String presentations = '/presentations';
  static const String presenterHud = '/session/presenter';
  static const String audienceJoin = '/session/join';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.initial,
      builder: (context, state) => const MainShellView(),
    ),
    GoRoute(
      path: AppRoutes.dashboard,
      builder: (context, state) => const MainShellView(),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginView(),
    ),
    GoRoute(
      path: AppRoutes.register,
      builder: (context, state) => const SignupView(),
    ),
    GoRoute(
      path: AppRoutes.presentations,
      builder: (context, state) => const PresentationListView(),
    ),
    GoRoute(
      path: AppRoutes.presenterHud,
      builder: (context, state) => const PresenterHudView(),
    ),
    GoRoute(
      path: AppRoutes.audienceJoin,
      builder: (context, state) => const AudienceJoinView(),
    ),
  ],
);
