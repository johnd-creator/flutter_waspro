import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

/// Base API Response envelope
/// All API responses follow this structure
@Freezed(genericArgumentFactories: true)
class ApiResponse<T> with _$ApiResponse<T> {
  const factory ApiResponse({
    required bool success,
    required String message,
    required T data,
    @Default({}) Map<String, dynamic> meta,
  }) = ApiResponseData;

  factory ApiResponse.fromJson(Map<String, dynamic> json, T Function(Object?) dataParser) =>
      _$ApiResponseFromJson(json, dataParser);
}

/// API Error Response
@freezed
class ApiErrorResponse with _$ApiErrorResponse {
  const factory ApiErrorResponse({
    required bool success,
    required String message,
    String? errorCode,
    @Default({}) Map<String, dynamic> errors,
  }) = ApiErrorResponseData;

  factory ApiErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorResponseFromJson(json);
}

/// Pagination metadata
@freezed
class PaginationMeta with _$PaginationMeta {
  const factory PaginationMeta({
    required int currentPage,
    required int perPage,
    required int total,
    required int lastPage,
    @Default([]) List<String> filters,
    DateTime? serverTime,
  }) = PaginationMetaData;

  factory PaginationMeta.fromJson(Map<String, dynamic> json) =>
      _$PaginationMetaFromJson(json);
}

/// API Response with pagination
@Freezed(genericArgumentFactories: true)
class PaginatedApiResponse<T> with _$PaginatedApiResponse<T> {
  const factory PaginatedApiResponse({
    required bool success,
    required String message,
    required List<T> data,
    required PaginationMeta meta,
  }) = PaginatedApiResponseData<T>;

  factory PaginatedApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) dataParser,
  ) =>
      _$PaginatedApiResponseFromJson(json, dataParser);
}

/// List API Response (shortcut for lists without pagination)
@Freezed(genericArgumentFactories: true)
class ListApiResponse<T> with _$ListApiResponse<T> {
  const factory ListApiResponse({
    required bool success,
    required String message,
    required List<T> data,
  }) = ListApiResponseData<T>;

  factory ListApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) dataParser,
  ) =>
      _$ListApiResponseFromJson(json, dataParser);
}
