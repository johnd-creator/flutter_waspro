import 'package:flutter_test/flutter_test.dart';

import 'package:waspro_m/core/error/failures.dart';
import 'package:waspro_m/core/network/base_repository.dart';
import 'package:waspro_m/features/profile/domain/profile_repository.dart';
import 'package:waspro_m/features/profile/presentation/providers/profile_state.dart';
import 'package:waspro_m/shared/models/profile_model.dart';

class _FakeProfileRepository implements ProfileRepository {
  Either<Failure, ProfileResponse> profileResult;
  Either<Failure, ProfileResponse> updateResult;
  Either<Failure, void> passwordResult;

  _FakeProfileRepository({
    required this.profileResult,
    required this.updateResult,
    required this.passwordResult,
  });

  @override
  Future<Either<Failure, ProfileResponse>> getProfile() async => profileResult;

  @override
  Future<Either<Failure, ProfileResponse>> updateProfile(
    UpdateProfileRequest request,
  ) async =>
      updateResult;

  @override
  Future<Either<Failure, void>> changePassword(
    ChangePasswordRequest request,
  ) async =>
      passwordResult;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  final profile = ProfileResponse(
    id: 'user-1',
    name: 'Jane Doe',
    email: 'jane@example.com',
    avatar: null,
    phone: '08123456789',
    address: 'Jakarta',
    createdAt: DateTime(2024, 1, 1),
    updatedAt: DateTime(2024, 1, 2),
  );

  group('ProfileNotifier', () {
    test('loadProfile stores fetched profile on success', () async {
      final notifier = ProfileNotifier(
        _FakeProfileRepository(
          profileResult: Either.right(profile),
          updateResult: Either.right(profile),
          passwordResult: Either.right(null),
        ),
      );

      await notifier.loadProfile();

      expect(notifier.state.profile, profile);
      expect(notifier.state.isLoading, isFalse);
      expect(notifier.state.errorMessage, isNull);
    });

    test('updateProfile stores success message on success', () async {
      final notifier = ProfileNotifier(
        _FakeProfileRepository(
          profileResult: Either.right(profile),
          updateResult: Either.right(profile.copyWith(name: 'Updated Jane')),
          passwordResult: Either.right(null),
        ),
      );

      final result = await notifier.updateProfile(
        const UpdateProfileRequest(name: 'Updated Jane'),
      );

      expect(result, isTrue);
      expect(notifier.state.profile?.name, 'Updated Jane');
      expect(notifier.state.successMessage, 'Profile updated successfully');
    });

    test('changePassword exposes failure message on error', () async {
      final notifier = ProfileNotifier(
        _FakeProfileRepository(
          profileResult: Either.right(profile),
          updateResult: Either.right(profile),
          passwordResult: Either.left(
            const ValidationFailure(message: 'Current password is incorrect'),
          ),
        ),
      );

      final result = await notifier.changePassword(
        const ChangePasswordRequest(
          currentPassword: 'wrong-password',
          newPassword: 'Password123',
          newPasswordConfirmation: 'Password123',
        ),
      );

      expect(result, isFalse);
      expect(notifier.state.errorMessage, 'Current password is incorrect');
      expect(notifier.state.isChangingPassword, isFalse);
    });
  });
}
