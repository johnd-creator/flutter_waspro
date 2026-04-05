import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../auth_state.dart';
import '../../../config/theme_config.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';

/// App Wrapper
///
/// Wraps the entire app and handles authentication state
/// Shows appropriate screen based on auth status
class AppWrapper extends ConsumerWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authStatus = ref.watch(authStatusProvider);
    final isLoading = ref.watch(isLoadingProvider);

    // Show splash screen while initializing or loading
    if (authStatus == AuthStatus.initial || isLoading) {
      return const SplashScreen();
    }

    // Show login screen if not authenticated
    if (authStatus == AuthStatus.unauthenticated) {
      return const LoginScreen();
    }

    // Show dashboard if authenticated
    if (authStatus == AuthStatus.authenticated) {
      return const DashboardScreen();
    }

    // Show error screen (shouldn't normally happen)
    return const _ErrorScreen();
  }
}

/// Error Screen (fallback)
class _ErrorScreen extends StatelessWidget {
  const _ErrorScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: ThemeConfig.errorColor,
            ),
            const SizedBox(height: 16),
            Text(
              'An error occurred',
              style: ThemeConfig.headline4,
            ),
            const SizedBox(height: 8),
            const Text('Please restart the app'),
          ],
        ),
      ),
    );
  }
}
