import 'package:dio/dio.dart';
import '../error/exceptions.dart';
import '../error/failures.dart';
import 'api_client.dart';
import 'network_info.dart';

/// Base Repository
///
/// Provides common functionality for all repositories:
/// - Network connectivity checks
/// - Error handling (Exception → Failure conversion)
/// - Offline-first logic
abstract class BaseRepository {
  final NetworkInfo networkInfo;
  final ApiClient apiClient;

  BaseRepository({
    required this.networkInfo,
    required this.apiClient,
  });

  Dio get dio => apiClient.dio;

  /// Check if device is online
  Future<bool> get isOnline async {
    return await networkInfo.isConnected;
  }

  /// Execute API call with error handling
  ///
  /// Converts AppExceptions to Failures
  /// Returns [Either<Failure, T>] with Right(data) on success
  /// Returns [Either<Failure, T>] with Left(Failure) on error
  Future<Either<Failure, T>> executeApiCall<T>(
    Future<T> Function() apiCall,
  ) async {
    try {
      final result = await apiCall();
      return Either.right(result);
    } on AppException catch (e) {
      return Either.left(_mapExceptionToFailure(e));
    } on DioException catch (e) {
      // This shouldn't happen as ErrorInterceptor should convert DioExceptions
      // But handling it just in case
      return Either.left(
        ServerFailure(
          message: e.message ?? 'Network error',
          statusCode: e.response?.statusCode ?? 0,
        ),
      );
    } catch (e) {
      return Either.left(UnknownFailure(message: e.toString()));
    }
  }

  /// Execute API call only when online
  ///
  /// Returns [Either<Failure, T>] with Left(NoInternetFailure) if offline
  Future<Either<Failure, T>> executeOnlineApiCall<T>(
    Future<T> Function() apiCall,
  ) async {
    final connected = await isOnline;
    if (!connected) {
      return Either.left(const NoInternetFailure());
    }
    return executeApiCall(apiCall);
  }

  /// Map Exception to Failure
  Failure _mapExceptionToFailure(AppException exception) {
    switch (exception) {
      case UnauthorizedException _:
        return const UnauthorizedFailure();
      case ForbiddenException _:
        return const ForbiddenFailure();
      case NotFoundException _:
        return const NotFoundFailure();
      case ValidationException ex:
        return ValidationFailure(
          message: ex.message,
          errors: ex.errors,
          statusCode: ex.statusCode ?? 0,
        );
      case ConflictException _:
        return const ConflictFailure();
      case NetworkException _:
        return const NetworkFailure();
      case TimeoutException _:
        return const TimeoutFailure();
      case NoInternetException _:
        return const NoInternetFailure();
      case CacheException _:
        return const CacheFailure();
      case DatabaseException _:
        return const DatabaseFailure();
      case SyncException _:
        return const SyncFailure();
      case SecureStorageException _:
        return const SecureStorageFailure();
      case TokenExpiredException _:
        return const TokenExpiredFailure();
      case InvalidCredentialsException _:
        return const InvalidCredentialsFailure();
      case AuthenticationException _:
        return const AuthenticationFailure();
      case ServerException _:
        return ServerFailure(
          message: exception.message,
          statusCode: exception.statusCode ?? 0,
        );
      default:
        return UnknownFailure(message: exception.message);
    }
  }
}

/// Either type for functional error handling
class Either<L, R> {
  final L? _left;
  final R? _right;

  Either.left(L value) : _left = value, _right = null;
  Either.right(R value) : _left = null, _right = value;

  bool isLeft() => _left != null;
  bool isRight() => _right != null;

  L? get left => _left;
  R? get right => _right;

  B fold<B>(
    B Function(L) ifLeft,
    B Function(R) ifRight,
  ) {
    if (_left != null) return ifLeft(_left as L);
    return ifRight(_right as R);
  }

  Either<L, R2> map<R2>(R2 Function(R) fn) {
    if (_right != null) {
      return Either.right(fn(_right as R));
    }
    return Either.left(_left as L);
  }

  R2? getOrElse<R2>(R2 Function() defaultValue) {
    if (_right != null) {
      return _right as R2;
    }
    return defaultValue();
  }
}

/// Extension to create Right values easily
extension RightEither<R> on R {
  Either<Failure, R> toRight() {
    return Either.right(this);
  }
}

/// Extension to create Left values easily
extension LeftEither<L> on L {
  Either<L, dynamic> toLeft() {
    return Either.left(this);
  }
}
