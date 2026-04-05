import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:waspro_m/core/auth/infrastructure/auth_repository.dart';
import 'package:waspro_m/core/auth/presentation/auth_state.dart';
import 'package:waspro_m/core/network/api_client.dart';
import 'package:waspro_m/core/network/network_info.dart';
import 'package:waspro_m/core/storage/secure_storage_service.dart';
import 'package:waspro_m/features/sync/providers/sync_provider.dart';
import 'package:waspro_m/main.dart';
import 'package:waspro_m/shared/widgets/app_shell.dart';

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
  _TestAuthNotifier(AuthState initialState) : _initialState = initialState, super(_FakeAuthRepository());

  final AuthState _initialState;

  @override
  Future<void> initialize() async {
    state = _initialState;
  }
}

GoRouter _testRouter() {
  return GoRouter(
    initialLocation: '/dashboard',
    routes: [
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const Scaffold(body: Text('Dashboard Body')),
          ),
          GoRoute(
            path: '/waste-records',
            builder: (context, state) => const Scaffold(body: Text('Waste Body')),
          ),
          GoRoute(
            path: '/transportations',
            builder: (context, state) => const Scaffold(body: Text('Transportation Body')),
          ),
          GoRoute(
            path: '/approvals',
            builder: (context, state) => const Scaffold(body: Text('Approvals Body')),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const Scaffold(body: Text('Profile Body')),
          ),
        ],
      ),
    ],
  );
}

Widget _buildShellTestApp({
  required List<String> permissions,
  required SyncUIState syncState,
}) {
  return ProviderScope(
    overrides: [
      shellPermissionsProvider.overrideWithValue(permissions),
      shellSyncStateProvider.overrideWithValue(syncState),
    ],
    child: MaterialApp.router(
      routerConfig: _testRouter(),
    ),
  );
}

void main() {
  testWidgets('router shows login screen when unauthenticated', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authStateProvider.overrideWith(
            (ref) => _TestAuthNotifier(const AuthState(status: AuthStatus.unauthenticated)),
          ),
        ],
        child: const MyApp(),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Waspro Mobile'), findsWidgets);
    expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget);
  });

  testWidgets('app shell shows all tabs when permissions are empty', (WidgetTester tester) async {
    await tester.pumpWidget(
      _buildShellTestApp(
        permissions: const [],
        syncState: const SyncUIState(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Waste'), findsOneWidget);
    expect(find.text('Transport'), findsOneWidget);
    expect(find.text('Approvals'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('app shell hides tabs based on permissions', (WidgetTester tester) async {
    await tester.pumpWidget(
      _buildShellTestApp(
        permissions: const ['dashboard.view', 'profile.view'],
        syncState: const SyncUIState(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Waste'), findsNothing);
    expect(find.text('Transport'), findsNothing);
    expect(find.text('Approvals'), findsNothing);
  });

  testWidgets('app shell shows offline sync banner and pending count', (WidgetTester tester) async {
    await tester.pumpWidget(
      _buildShellTestApp(
        permissions: const [],
        syncState: const SyncUIState(
          isConnected: false,
          pendingCount: 3,
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(
      find.text('Offline mode active. Changes will sync when connection returns.'),
      findsOneWidget,
    );
    expect(find.text('3'), findsOneWidget);
  });
}
