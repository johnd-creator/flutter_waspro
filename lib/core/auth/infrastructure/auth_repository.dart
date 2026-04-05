import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/error/failures.dart';
import '../../../core/network/base_repository.dart';
import '../../../core/network/network_info.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../../../shared/models/auth_model.dart';

/// Auth Repository Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  final secureStorage = ref.watch(secureStorageProvider);
  return AuthRepository(
    apiClient: apiClient,
    networkInfo: networkInfo,
    secureStorage: secureStorage,
  );
});

/// Auth Repository
///
/// Handles authentication operations:
/// - Login
/// - Logout
/// - Get current user context
/// - Token management
class AuthRepository extends BaseRepository {
  final SecureStorageService secureStorage;

  AuthRepository({
    required super.networkInfo,
    required super.apiClient,
    required this.secureStorage,
  });

  // ===========================================================================
  // LOGIN
  // ===========================================================================

  /// Login with email and password
  ///
  /// Returns [Right<LoginResponse>] on success
  /// Returns [Left<Failure>] on error
  Future<Either<Failure, LoginResponse>> login({
    required String email,
    required String password,
  }) async {
    return executeOnlineApiCall(() async {
      final response = await dio.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
          'device_name': 'flutter-mobile',
        },
      );

      // Parse response
      final data = response.data['data'];
      final loginResponse = LoginResponse.fromJson(data);

      // Save token
      await secureStorage.saveAccessToken(loginResponse.accessToken);

      // Save user ID
      await secureStorage.saveUserId(loginResponse.context.user.id);

      return loginResponse;
    });
  }

  // ===========================================================================
  // LOGOUT
  // ===========================================================================

  /// Logout current user
  ///
  /// Returns [Right<String>] success message on success
  /// Returns [Left<Failure>] on error
  Future<Either<Failure, String>> logout() async {
    return executeOnlineApiCall(() async {
      final response = await dio.post(ApiConstants.logout);

      // Clear local storage
      await secureStorage.clearAll();

      return response.data['message'] ?? 'Logout successful';
    });
  }

  /// Force logout (clear local data without API call)
  ///
  /// Use this when token is expired or invalid
  Future<void> forceLogout() async {
    await secureStorage.clearAll();
  }

  // ===========================================================================
  // USER CONTEXT
  // ===========================================================================

  /// Get current user context
  ///
  /// Returns [Right<MeResponse>] on success
  /// Returns [Left<Failure>] on error
  Future<Either<Failure, MeResponse>> getCurrentUser() async {
    return executeOnlineApiCall(() async {
      final response = await dio.get(ApiConstants.authMe);

      final data = response.data['data'];
      return MeResponse.fromJson(data);
    });
  }

  /// Get cached user context from local storage
  ///
  /// Returns null if no cached data
  Future<Map<String, dynamic>?> getCachedUserContext() async {
    final userId = await secureStorage.getUserId();
    if (userId == null) return null;

    // TODO: Fetch from local database
    // This will be implemented when we have the full database setup
    return null;
  }

  // ===========================================================================
  // SESSION MANAGEMENT
  // ===========================================================================

  /// Check if user is logged in
  ///
  /// Returns true if valid token exists
  Future<bool> isLoggedIn() async {
    return await secureStorage.hasValidToken();
  }

  /// Get access token
  ///
  /// Returns null if not logged in
  Future<String?> getAccessToken() async {
    return await secureStorage.getAccessToken();
  }

  /// Refresh token (if supported by backend)
  ///
  /// Returns [Right<String>] new token on success
  /// Returns [Left<Failure>] on error
  Future<Either<Failure, String>> refreshToken() async {
    // TODO: Implement refresh token logic
    // This depends on backend support
    return Either.left(
      const UnknownFailure(message: 'Token refresh not implemented yet'),
    );
  }

  // ===========================================================================
  // VALIDATION
  // ===========================================================================

  /// Validate email format
  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  /// Validate password strength
  /// Minimum 8 characters, at least one letter and one number
  bool isValidPassword(String password) {
    if (password.length < 8) return false;

    final hasLetter = RegExp(r'[a-zA-Z]').hasMatch(password);
    final hasNumber = RegExp(r'[0-9]').hasMatch(password);

    return hasLetter && hasNumber;
  }

  /// Validate login input
  String? validateLoginInput({
    required String email,
    required String password,
  }) {
    if (email.isEmpty) {
      return 'Email is required';
    }

    if (!isValidEmail(email)) {
      return 'Invalid email format';
    }

    if (password.isEmpty) {
      return 'Password is required';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null; // Valid
  }

  // ===========================================================================
  // TOKEN EXPIRY HANDLING
  // ===========================================================================

  /// Check if token is expired
  ///
  /// This is a basic check. For production, implement proper JWT parsing
  Future<bool> isTokenExpired() async {
    // TODO: Implement proper JWT token parsing
    // For now, just check if token exists
    final token = await secureStorage.getAccessToken();
    return token == null || token.isEmpty;
  }

  /// Handle token expiry
  ///
  /// Clears token and returns true if token was expired
  Future<bool> handleTokenExpiry() async {
    final expired = await isTokenExpired();
    if (expired) {
      await forceLogout();
    }
    return expired;
  }
}
