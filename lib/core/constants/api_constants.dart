import 'package:flutter/foundation.dart';

/// API Constants untuk waspro mobile app
class ApiConstants {
  // Compile-time override for custom backend targets.
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );

  // Default production API.
  static const String productionBaseUrl = 'https://api.waspro.dev/api/v1';

  // Development URL (untuk testing lokal)
  static const String devBaseUrl = 'http://10.0.2.2:8000/api/v1';

  // Use emulator-local backend in debug unless explicitly overridden.
  static String get effectiveBaseUrl {
    if (baseUrl.isNotEmpty) {
      return baseUrl;
    }

    return kDebugMode ? devBaseUrl : productionBaseUrl;
  }

  // Timeout values
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // API Endpoints
  static const String auth = '/auth';
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String authMe = '/auth/me';

  static const String me = '/me';
  static const String dashboard = '/dashboard';
  static const String lookups = '/lookups';

  static const String profile = '/profile';
  static const String changePassword = '/profile/password';

  static const String wasteRecords = '/waste-records';
  static const String wasteRecordsPendingApproval = '/waste-records/pending-approval';

  static const String transportations = '/transportations';
  static const String transportationOptions = '/transportations/options';

  static const String faba = '/faba';
  static const String fabaOptions = '/faba/options';
  static const String fabaProduction = '/faba/production';
  static const String fabaUtilization = '/faba/utilization';
  static const String fabaAdjustments = '/faba/adjustments';
  static const String fabaDashboard = '/faba/dashboard';
  static const String fabaRecaps = '/faba/recaps';
  static const String fabaApprovals = '/faba/approvals';

  // Headers
  static const String contentType = 'application/json';
  static const String accept = 'application/json';
  static const String authorization = 'Authorization';

  // Error Codes
  static const String unauthenticated = 'UNAUTHENTICATED';
  static const String forbidden = 'FORBIDDEN';
  static const String validationError = 'VALIDATION_ERROR';
  static const String notFound = 'NOT_FOUND';
  static const String conflict = 'CONFLICT';

  // Pagination
  static const int defaultPerPage = 15;
  static const int maxPerPage = 100;
}
