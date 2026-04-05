import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/api_client.dart';
import '../../../../shared/models/profile_model.dart';
import '../../../../core/error/failures.dart';

/// Profile Repository
///
/// Handles all profile-related operations:
/// - Fetch user profile
/// - Update profile information
/// - Change password
/// - Avatar upload
final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final networkInfo = ref.watch(networkInfoProvider);
  final apiClient = ref.watch(apiClientProvider);

  return ProfileRepository._(
    networkInfo: networkInfo,
    apiClient: apiClient,
  );
});

class ProfileRepository extends BaseRepository {
  ProfileRepository._({
    required super.networkInfo,
    required super.apiClient,
  });

  // ===========================================================================
  // FETCH OPERATIONS
  // ===========================================================================

  /// Get user profile
  ///
  /// Returns [Either<Failure, ProfileResponse>]
  Future<Either<Failure, ProfileResponse>> getProfile() async {
    final connected = await isOnline;

    if (!connected) {
      return Either.left(
        const NoInternetFailure(message: 'Cannot fetch profile while offline'),
      );
    }

    try {
      final response = await apiClient.dio.get('/profile');
      final profile = ProfileResponse.fromJson(response.data['data']);

      return Either.right(profile);
    } catch (e) {
      return Either.left(_mapExceptionToFailure(e));
    }
  }

  // ===========================================================================
  // UPDATE OPERATIONS
  // ===========================================================================

  /// Update user profile
  ///
  /// Returns [Either<Failure, ProfileResponse>]
  Future<Either<Failure, ProfileResponse>> updateProfile(
    UpdateProfileRequest request,
  ) async {
    final connected = await isOnline;

    if (!connected) {
      return Either.left(
        const NoInternetFailure(message: 'Cannot update profile while offline'),
      );
    }

    try {
      final response = await apiClient.dio.put(
        '/profile',
        data: request.toJson(),
      );

      final profile = ProfileResponse.fromJson(response.data['data']);

      return Either.right(profile);
    } catch (e) {
      return Either.left(_mapExceptionToFailure(e));
    }
  }

  /// Update user avatar
  ///
  /// Returns [Either<Failure, String]> (avatar URL)
  Future<Either<Failure, String>> updateAvatar(
    String filePath,
  ) async {
    final connected = await isOnline;

    if (!connected) {
      return Either.left(
        const NoInternetFailure(message: 'Cannot update avatar while offline'),
      );
    }

    try {
      // TODO: Implement multipart file upload
      // For now, return a placeholder response
      await Future.delayed(const Duration(seconds: 1));

      return Either.right('https://api.example.com/avatars/new-avatar.jpg');
    } catch (e) {
      return Either.left(_mapExceptionToFailure(e));
    }
  }

  // ===========================================================================
  // PASSWORD OPERATIONS
  // ===========================================================================

  /// Change password
  ///
  /// Returns [Either<Failure, void>]
  Future<Either<Failure, void>> changePassword(
    ChangePasswordRequest request,
  ) async {
    final connected = await isOnline;

    if (!connected) {
      return Either.left(
        const NoInternetFailure(message: 'Cannot change password while offline'),
      );
    }

    try {
      await apiClient.dio.post(
        '/profile/change-password',
        data: request.toJson(),
      );

      return Either.right(null);
    } catch (e) {
      return Either.left(_mapExceptionToFailure(e));
    }
  }

  // ===========================================================================
  // UTILITY METHODS
  // ===========================================================================

  Failure _mapExceptionToFailure(dynamic e) {
    if (e.toString().contains('401')) {
      return const UnauthorizedFailure(message: 'Current password is incorrect');
    } else if (e.toString().contains('422')) {
      return const ValidationFailure(message: 'Validation error. Please check your input.');
    } else if (e.toString().contains('404')) {
      return const NotFoundFailure(message: 'Profile not found');
    } else {
      return UnknownFailure(message: e.toString());
    }
  }
}
