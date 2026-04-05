import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Logging Interceptor
///
/// Logs all requests and responses in development mode
/// Only active in debug mode
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('=== API Request ===');
      print('Method: ${options.method}');
      print('URL: ${options.uri}');
      print('Headers: ${options.headers}');
      print('Data: ${options.data}');
      print('Query Parameters: ${options.queryParameters}');
      print('==================');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      print('=== API Response ===');
      print('Status Code: ${response.statusCode}');
      print('Status Message: ${response.statusMessage}');
      print('Data: ${response.data}');
      print('Headers: ${response.headers}');
      print('===================');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('=== API Error ===');
      print('Type: ${err.type}');
      print('Message: ${err.message}');
      print('Error: ${err.error}');
      if (err.response != null) {
        print('Status Code: ${err.response?.statusCode}');
        print('Status Message: ${err.response?.statusMessage}');
        print('Data: ${err.response?.data}');
      }
      print('=================');
    }
    handler.next(err);
  }
}
