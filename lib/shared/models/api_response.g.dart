// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApiResponseDataImpl<T> _$$ApiResponseDataImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    _$ApiResponseDataImpl<T>(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: fromJsonT(json['data']),
      meta: json['meta'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$ApiResponseDataImplToJson<T>(
  _$ApiResponseDataImpl<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': toJsonT(instance.data),
      'meta': instance.meta,
    };

_$ApiErrorResponseDataImpl _$$ApiErrorResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$ApiErrorResponseDataImpl(
      success: json['success'] as bool,
      message: json['message'] as String,
      errorCode: json['errorCode'] as String?,
      errors: json['errors'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$ApiErrorResponseDataImplToJson(
        _$ApiErrorResponseDataImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'errorCode': instance.errorCode,
      'errors': instance.errors,
    };

_$PaginationMetaDataImpl _$$PaginationMetaDataImplFromJson(
        Map<String, dynamic> json) =>
    _$PaginationMetaDataImpl(
      currentPage: (json['currentPage'] as num).toInt(),
      perPage: (json['perPage'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      lastPage: (json['lastPage'] as num).toInt(),
      filters: (json['filters'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      serverTime: json['serverTime'] == null
          ? null
          : DateTime.parse(json['serverTime'] as String),
    );

Map<String, dynamic> _$$PaginationMetaDataImplToJson(
        _$PaginationMetaDataImpl instance) =>
    <String, dynamic>{
      'currentPage': instance.currentPage,
      'perPage': instance.perPage,
      'total': instance.total,
      'lastPage': instance.lastPage,
      'filters': instance.filters,
      'serverTime': instance.serverTime?.toIso8601String(),
    };

_$PaginatedApiResponseDataImpl<T> _$$PaginatedApiResponseDataImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    _$PaginatedApiResponseDataImpl<T>(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>).map(fromJsonT).toList(),
      meta: PaginationMeta.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PaginatedApiResponseDataImplToJson<T>(
  _$PaginatedApiResponseDataImpl<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data.map(toJsonT).toList(),
      'meta': instance.meta,
    };

_$ListApiResponseDataImpl<T> _$$ListApiResponseDataImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    _$ListApiResponseDataImpl<T>(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>).map(fromJsonT).toList(),
    );

Map<String, dynamic> _$$ListApiResponseDataImplToJson<T>(
  _$ListApiResponseDataImpl<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data.map(toJsonT).toList(),
    };
