import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/api_constants.dart';
import '../storage/secure_storage_service.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

/// API Client Provider
final apiClientProvider = Provider<ApiClient>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  return ApiClient(secureStorage: secureStorage);
});

/// API Client using Dio
///
/// Handles HTTP requests with interceptors for:
/// - Authentication (bearer token)
/// - Error handling
/// - Logging (development only)
class ApiClient {
  late final Dio dio;

  ApiClient({required SecureStorageService secureStorage}) {
    if (kDebugMode) {
      debugPrint('ApiClient baseUrl: ${ApiConstants.effectiveBaseUrl}');
    }

    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.effectiveBaseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        sendTimeout: ApiConstants.sendTimeout,
        headers: {
          'Content-Type': ApiConstants.contentType,
          'Accept': ApiConstants.accept,
        },
      ),
    );

    // Add interceptors
    dio.interceptors.addAll([
      AuthInterceptor(dio: dio, secureStorage: secureStorage),
      ErrorInterceptor(),
      if (kDebugMode) LoggingInterceptor(),
    ]);
  }

  /// Set base URL (useful for testing)
  void setBaseUrl(String url) {
    dio.options.baseUrl = url;
  }

  /// Get current base URL
  String getBaseUrl() {
    return dio.options.baseUrl;
  }
}
