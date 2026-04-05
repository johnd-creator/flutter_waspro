import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:waspro_m/core/auth/infrastructure/auth_repository.dart';
import 'package:waspro_m/core/auth/presentation/auth_state.dart';
import 'package:waspro_m/core/network/api_client.dart';
import 'package:waspro_m/core/network/network_info.dart';
import 'package:waspro_m/core/storage/secure_storage_service.dart';
import 'package:waspro_m/main.dart';
import 'package:waspro_m/shared/models/auth_model.dart';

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

class _UnauthenticatedNotifier extends AuthNotifier {
  _UnauthenticatedNotifier() : super(_FakeAuthRepository());

  @override
  Future<void> initialize() async {
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

class _AuthenticatedNotifier extends AuthNotifier {
  _AuthenticatedNotifier() : super(_FakeAuthRepository());

  @override
  Future<void> initialize() async {
    state = const AuthState(
      status: AuthStatus.authenticated,
      user: User(
        id: 'user-1',
        name: 'Jane Doe',
        email: 'jane@example.com',
      ),
      organization: Organization(
        id: 'org-1',
        name: 'Acme Waste',
        code: 'ACME',
      ),
      role: Role(
        id: 'role-1',
        name: 'Admin',
        slug: 'admin',
      ),
      permissions: [
        'dashboard.view',
        'waste_records.view',
        'waste_records.approve',
        'transportations.view',
        'profile.view',
      ],
    );
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App smoke flows', () {
    testWidgets('unauthenticated users land on login', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authStateProvider.overrideWith((ref) => _UnauthenticatedNotifier()),
          ],
          child: const MyApp(),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget);
      expect(find.text('Waspro Mobile'), findsWidgets);
    });

    testWidgets('authenticated users land on dashboard shell', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authStateProvider.overrideWith((ref) => _AuthenticatedNotifier()),
          ],
          child: const MyApp(),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Dashboard'), findsWidgets);
      expect(find.text('Welcome, Jane Doe!'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('authenticated users can navigate shell tabs', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authStateProvider.overrideWith((ref) => _AuthenticatedNotifier()),
          ],
          child: const MyApp(),
        ),
      );

      await tester.pumpAndSettle();

      await tester.tap(find.text('Approvals').last);
      await tester.pumpAndSettle();
      expect(find.text('Approval Queue Pending'), findsOneWidget);

      await tester.tap(find.text('Dashboard').last);
      await tester.pumpAndSettle();
      expect(find.text('Welcome, Jane Doe!'), findsOneWidget);
    });
  });
}
