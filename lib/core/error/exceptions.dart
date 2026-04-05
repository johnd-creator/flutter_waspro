// Custom exceptions for the data and infrastructure layers.

abstract class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => message;
}

// Network Exceptions
class NetworkException extends AppException {
  const NetworkException({
    super.message = 'Network error occurred',
    super.statusCode,
  });
}

class ServerException extends AppException {
  const ServerException({
    super.message = 'Server error occurred',
    required super.statusCode,
  });
}

class UnauthorizedException extends ServerException {
  const UnauthorizedException({
    super.message = 'Unauthorized - Please login again',
  }) : super(statusCode: 401);
}

class ForbiddenException extends ServerException {
  const ForbiddenException({
    super.message = 'Forbidden - You don\'t have permission',
  }) : super(statusCode: 403);
}

class NotFoundException extends ServerException {
  const NotFoundException({
    super.message = 'Resource not found',
  }) : super(statusCode: 404);
}

class ValidationException extends ServerException {
  final Map<String, List<String>>? errors;

  const ValidationException({
    super.message = 'Validation error',
    this.errors,
    required super.statusCode,
  });
}

class ConflictException extends ServerException {
  const ConflictException({
    super.message = 'Resource conflict',
  }) : super(statusCode: 409);
}

class TimeoutException extends AppException {
  const TimeoutException({
    super.message = 'Request timeout',
  });
}

class NoInternetException extends AppException {
  const NoInternetException({
    super.message = 'No internet connection',
  });
}

// Cache Exceptions
class CacheException extends AppException {
  const CacheException({
    super.message = 'Cache error occurred',
  });
}

// Database Exceptions
class DatabaseException extends AppException {
  const DatabaseException({
    super.message = 'Database error occurred',
  });
}

// Sync Exceptions
class SyncException extends AppException {
  const SyncException({
    super.message = 'Sync error occurred',
  });
}

class ConflictResolutionException extends AppException {
  const ConflictResolutionException({
    super.message = 'Conflict resolution failed',
  });
}

// Storage Exceptions
class SecureStorageException extends AppException {
  const SecureStorageException({
    super.message = 'Secure storage error occurred',
  });
}

// Authentication Exceptions
class AuthenticationException extends AppException {
  const AuthenticationException({
    super.message = 'Authentication failed',
  });
}

class TokenExpiredException extends AuthenticationException {
  const TokenExpiredException({
    super.message = 'Token has expired',
  });
}

class InvalidCredentialsException extends AuthenticationException {
  const InvalidCredentialsException({
    super.message = 'Invalid email or password',
  });
}
