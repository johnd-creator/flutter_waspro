import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../storage/secure_storage_service.dart';

/// Auth Interceptor
///
/// Automatically attaches bearer token to all requests
/// Handles 401 responses by clearing token and forcing re-login
class AuthInterceptor extends Interceptor {
  final Dio dio;
  final SecureStorageService secureStorage;

  AuthInterceptor({
    required this.dio,
    required this.secureStorage,
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Attach bearer token if available
    final token = await secureStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Handle 401 Unauthorized
    if (err.response?.statusCode == 401) {
      // Clear stored token
      await secureStorage.clearTokens();

      // TODO: Navigate to login screen
      // This will be implemented when routing is set up

      if (kDebugMode) {
        print('AuthInterceptor: 401 Unauthorized - Token cleared');
      }
    }

    handler.next(err);
  }
}
