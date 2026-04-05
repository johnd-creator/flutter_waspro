import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:waspro_m/core/auth/infrastructure/auth_repository.dart';
import 'package:waspro_m/core/auth/presentation/auth_state.dart';
import 'package:waspro_m/core/auth/presentation/screens/login_screen.dart';
import 'package:waspro_m/core/network/api_client.dart';
import 'package:waspro_m/core/network/network_info.dart';
import 'package:waspro_m/core/storage/secure_storage_service.dart';
import 'package:waspro_m/core/config/theme_config.dart';

class _FakeSecureStorageService extends SecureStorageService {
  @override
  Future<bool> hasValidToken() async => false;

  @override
  Future<void> clearAll() async {}
}

class _FakeNetworkInfo extends NetworkInfo {
  @override
  Future<bool> get isConnected async => true;
}

class _FakeAuthRepository extends AuthRepository {
  _FakeAuthRepository()
      : super(
          networkInfo: _FakeNetworkInfo(),
          apiClient: ApiClient(secureStorage: _FakeSecureStorageService()),
          secureStorage: _FakeSecureStorageService(),
        );
}

class _TestAuthNotifier extends AuthNotifier {
  _TestAuthNotifier() : super(_FakeAuthRepository());

  @override
  Future<void> initialize() async {
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

Widget _buildApp() {
  return ProviderScope(
    overrides: [
      authStateProvider.overrideWith((ref) => _TestAuthNotifier()),
    ],
    child: ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        theme: ThemeConfig.lightTheme,
        home: const LoginScreen(),
      ),
    ),
  );
}

void main() {
  final loginButtonFinder = find.widgetWithText(ElevatedButton, 'Sign In');

  testWidgets('login screen validates empty fields', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1400));
    await tester.pumpWidget(_buildApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(loginButtonFinder);
    await tester.tap(loginButtonFinder);
    await tester.pump();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('login screen validates invalid email and short password', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1400));
    await tester.pumpWidget(_buildApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'invalid-email');
    await tester.enterText(find.byType(TextFormField).at(1), '123');
    await tester.ensureVisible(loginButtonFinder);
    await tester.tap(loginButtonFinder);
    await tester.pump();

    expect(find.text('Please enter a valid email'), findsOneWidget);
    expect(find.text('Password must be at least 6 characters'), findsOneWidget);
  });
}
