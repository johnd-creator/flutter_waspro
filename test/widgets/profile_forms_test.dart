import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:waspro_m/core/auth/infrastructure/auth_repository.dart';
import 'package:waspro_m/core/auth/presentation/auth_state.dart';
import 'package:waspro_m/core/config/theme_config.dart';
import 'package:waspro_m/core/error/failures.dart';
import 'package:waspro_m/core/network/base_repository.dart';
import 'package:waspro_m/core/network/api_client.dart';
import 'package:waspro_m/core/network/network_info.dart';
import 'package:waspro_m/core/storage/secure_storage_service.dart';
import 'package:waspro_m/features/profile/domain/profile_repository.dart';
import 'package:waspro_m/features/profile/presentation/providers/profile_state.dart';
import 'package:waspro_m/features/profile/presentation/screens/change_password_screen.dart';
import 'package:waspro_m/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:waspro_m/shared/models/auth_model.dart';
import 'package:waspro_m/shared/models/profile_model.dart';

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
    state = const AuthState(
      status: AuthStatus.authenticated,
      user: User(
        id: 'user-1',
        name: 'Jane Doe',
        email: 'jane@example.com',
      ),
      organization: Organization(
        id: 'org-1',
        name: 'Acme',
        code: 'ACME',
      ),
      role: Role(
        id: 'role-1',
        name: 'Admin',
        slug: 'admin',
      ),
      permissions: ['profile.view'],
    );
  }
}

class _FakeProfileRepository implements ProfileRepository {
  @override
  Future<Either<Failure, ProfileResponse>> getProfile() async => Either.right(
        ProfileResponse(
          id: 'user-1',
          name: 'Jane Doe',
          email: 'jane@example.com',
          avatar: null,
          phone: '08123456789',
          address: 'Jakarta',
          createdAt: DateTime(2024, 1, 1),
          updatedAt: DateTime(2024, 1, 2),
        ),
      );

  @override
  Future<Either<Failure, ProfileResponse>> updateProfile(
    UpdateProfileRequest request,
  ) async =>
      Either.right(
        ProfileResponse(
          id: 'user-1',
          name: request.name ?? 'Jane Doe',
          email: 'jane@example.com',
          avatar: null,
          phone: request.phone ?? '08123456789',
          address: request.address ?? 'Jakarta',
          createdAt: DateTime(2024, 1, 1),
          updatedAt: DateTime(2024, 1, 2),
        ),
      );

  @override
  Future<Either<Failure, void>> changePassword(
    ChangePasswordRequest request,
  ) async =>
      Either.right(null);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestProfileNotifier extends ProfileNotifier {
  _TestProfileNotifier() : super(_FakeProfileRepository());
}

Widget _buildApp(Widget child) {
  return ProviderScope(
    overrides: [
      authStateProvider.overrideWith((ref) => _TestAuthNotifier()),
      profileNotifierProvider.overrideWith((ref) => _TestProfileNotifier()),
    ],
    child: ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) => MaterialApp(
        theme: ThemeConfig.lightTheme,
        home: child,
      ),
    ),
  );
}

void main() {
  testWidgets('edit profile screen validates invalid values', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    await tester.pumpWidget(_buildApp(const EditProfileScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'A');
    await tester.enterText(find.byType(TextFormField).at(1), '123');
    await tester.enterText(find.byType(TextFormField).at(2), '');
    await tester.ensureVisible(find.text('Save Changes'));
    await tester.tap(find.text('Save Changes'));
    await tester.pump();

    expect(find.text('Name must be at least 3 characters'), findsOneWidget);
    expect(find.text('Please enter a valid phone number'), findsOneWidget);
    expect(find.text('Please enter your address'), findsOneWidget);
  });

  testWidgets('change password screen validates mismatched passwords', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    await tester.pumpWidget(_buildApp(const ChangePasswordScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'old-password');
    await tester.enterText(find.byType(TextFormField).at(1), 'Password123');
    await tester.enterText(find.byType(TextFormField).at(2), 'Password999');
    final submitButton = find.widgetWithText(ElevatedButton, 'Change Password');
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pump();

    expect(find.text('Passwords do not match'), findsOneWidget);
  });
}
