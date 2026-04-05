import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../auth/presentation/auth_state.dart';
import '../auth/presentation/screens/login_screen.dart';
import '../auth/presentation/screens/splash_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/transportations/presentation/screens/transportations_list_screen.dart';
import '../../features/waste_records/presentation/screens/waste_records_list_screen.dart';
import '../../shared/widgets/app_shell.dart';

class RouterConfig {
  static const String splashRoute = '/splash';
  static const String loginRoute = '/login';
  static const String dashboardRoute = '/dashboard';
  static const String wasteRecordsRoute = '/waste-records';
  static const String transportationsRoute = '/transportations';
  static const String approvalsRoute = '/approvals';
  static const String profileRoute = '/profile';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final authStatus = ref.watch(authStatusProvider);

  return GoRouter(
    initialLocation: RouterConfig.splashRoute,
    redirect: (context, state) {
      final location = state.uri.path;
      final isSplash = location == RouterConfig.splashRoute;
      final isLogin = location == RouterConfig.loginRoute;

      if (authStatus == AuthStatus.initial || authStatus == AuthStatus.loading) {
        return isSplash ? null : RouterConfig.splashRoute;
      }

      if (authStatus == AuthStatus.unauthenticated || authStatus == AuthStatus.error) {
        return isLogin ? null : RouterConfig.loginRoute;
      }

      if (authStatus == AuthStatus.authenticated && (isSplash || isLogin)) {
        return RouterConfig.dashboardRoute;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: RouterConfig.splashRoute,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouterConfig.loginRoute,
        builder: (context, state) => const LoginScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: RouterConfig.dashboardRoute,
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: RouterConfig.wasteRecordsRoute,
            builder: (context, state) => const WasteRecordsListScreen(),
          ),
          GoRoute(
            path: RouterConfig.transportationsRoute,
            builder: (context, state) => const TransportationsListScreen(),
          ),
          GoRoute(
            path: RouterConfig.approvalsRoute,
            builder: (context, state) => const ApprovalsPlaceholderScreen(),
          ),
          GoRoute(
            path: RouterConfig.profileRoute,
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
});
