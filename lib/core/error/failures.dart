// Failures returned to the domain and presentation layers.

abstract class Failure {
  final String message;
  final int? statusCode;

  const Failure({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => message;
}

// Network Failures
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'Network error occurred',
    super.statusCode,
  });
}

class ServerFailure extends Failure {
  const ServerFailure({
    super.message = 'Server error occurred',
    required super.statusCode,
  });
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    super.message = 'Unauthorized - Please login again',
  }) : super(statusCode: 401);
}

class ForbiddenFailure extends Failure {
  const ForbiddenFailure({
    super.message = 'Forbidden - You don\'t have permission',
  }) : super(statusCode: 403);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.message = 'Resource not found',
  }) : super(statusCode: 404);
}

class ValidationFailure extends Failure {
  final Map<String, List<String>>? errors;

  const ValidationFailure({
    super.message = 'Validation error',
    this.errors,
    super.statusCode,
  });
}

class ConflictFailure extends Failure {
  const ConflictFailure({
    super.message = 'Resource conflict',
  }) : super(statusCode: 409);
}

class TimeoutFailure extends Failure {
  const TimeoutFailure({
    super.message = 'Request timeout',
  });
}

class NoInternetFailure extends Failure {
  const NoInternetFailure({
    super.message = 'No internet connection',
  });
}

// Cache Failures
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Cache error occurred',
  });
}

// Database Failures
class DatabaseFailure extends Failure {
  const DatabaseFailure({
    super.message = 'Database error occurred',
  });
}

// Sync Failures
class SyncFailure extends Failure {
  const SyncFailure({
    super.message = 'Sync error occurred',
  });
}

class ConflictResolutionFailure extends Failure {
  const ConflictResolutionFailure({
    super.message = 'Conflict resolution failed',
  });
}

// Storage Failures
class SecureStorageFailure extends Failure {
  const SecureStorageFailure({
    super.message = 'Secure storage error occurred',
  });
}

// Authentication Failures
class AuthenticationFailure extends Failure {
  const AuthenticationFailure({
    super.message = 'Authentication failed',
  });
}

class TokenExpiredFailure extends Failure {
  const TokenExpiredFailure({
    super.message = 'Token has expired',
  });
}

class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure({
    super.message = 'Invalid email or password',
  });
}

// Unknown Failure
class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = 'An unknown error occurred',
  });
}
