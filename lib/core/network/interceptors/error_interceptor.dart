import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../error/exceptions.dart';

/// Error Interceptor
///
/// Handles API errors and converts them to AppExceptions
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final exception = _handleDioError(err);

    if (kDebugMode) {
      print('ErrorInterceptor: ${exception.toString()}');
      if (err.response?.data != null) {
        print('Response data: ${err.response?.data}');
      }
    }

    final dioError = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      error: exception,
      type: err.type,
    );

    handler.next(dioError);
  }

  AppException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException();

      case DioExceptionType.badResponse:
        return _handleStatusCodeError(error.response!);

      case DioExceptionType.cancel:
        return const NetworkException(message: 'Request was cancelled');

      case DioExceptionType.connectionError:
        return const NoInternetException();

      case DioExceptionType.badCertificate:
        return const NetworkException(message: 'Bad SSL certificate');

      case DioExceptionType.unknown:
        return const NoInternetException();
    }
  }

  AppException _handleStatusCodeError(Response response) {
    final statusCode = response.statusCode;
    final data = response.data;

    // Try to extract error message from response
    String message = 'An error occurred';
    Map<String, dynamic>? errors;

    if (data is Map<String, dynamic>) {
      message = data['message'] ?? message;
      errors = data['errors'] != null ? Map<String, dynamic>.from(data['errors']) : null;
    }

    switch (statusCode) {
      case 400:
        return ValidationException(
          message: message,
          errors: errors?.map((k, v) => MapEntry(k, List<String>.from(v))),
          statusCode: statusCode ?? 400,
        );

      case 401:
        return const UnauthorizedException(message: 'Unauthorized');

      case 403:
        return const ForbiddenException(message: 'Forbidden');

      case 404:
        return const NotFoundException();

      case 409:
        return const ConflictException();

      default:
        if (statusCode != null && statusCode >= 500) {
          return ServerException(
            message: message,
            statusCode: statusCode,
          );
        } else {
          return ServerException(
            message: message,
            statusCode: statusCode ?? 0,
          );
        }
    }
  }
}
