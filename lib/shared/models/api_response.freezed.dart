// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ApiResponse<T> _$ApiResponseFromJson<T>(
    Map<String, dynamic> json, T Function(Object?) fromJsonT) {
  return ApiResponseData<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$ApiResponse<T> {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  T get data => throw _privateConstructorUsedError;
  Map<String, dynamic> get meta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApiResponseCopyWith<T, ApiResponse<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiResponseCopyWith<T, $Res> {
  factory $ApiResponseCopyWith(
          ApiResponse<T> value, $Res Function(ApiResponse<T>) then) =
      _$ApiResponseCopyWithImpl<T, $Res, ApiResponse<T>>;
  @useResult
  $Res call({bool success, String message, T data, Map<String, dynamic> meta});
}

/// @nodoc
class _$ApiResponseCopyWithImpl<T, $Res, $Val extends ApiResponse<T>>
    implements $ApiResponseCopyWith<T, $Res> {
  _$ApiResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? data = freezed,
    Object? meta = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApiResponseDataImplCopyWith<T, $Res>
    implements $ApiResponseCopyWith<T, $Res> {
  factory _$$ApiResponseDataImplCopyWith(_$ApiResponseDataImpl<T> value,
          $Res Function(_$ApiResponseDataImpl<T>) then) =
      __$$ApiResponseDataImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({bool success, String message, T data, Map<String, dynamic> meta});
}

/// @nodoc
class __$$ApiResponseDataImplCopyWithImpl<T, $Res>
    extends _$ApiResponseCopyWithImpl<T, $Res, _$ApiResponseDataImpl<T>>
    implements _$$ApiResponseDataImplCopyWith<T, $Res> {
  __$$ApiResponseDataImplCopyWithImpl(_$ApiResponseDataImpl<T> _value,
      $Res Function(_$ApiResponseDataImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? data = freezed,
    Object? meta = null,
  }) {
    return _then(_$ApiResponseDataImpl<T>(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
      meta: null == meta
          ? _value._meta
          : meta // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _$ApiResponseDataImpl<T> implements ApiResponseData<T> {
  const _$ApiResponseDataImpl(
      {required this.success,
      required this.message,
      required this.data,
      final Map<String, dynamic> meta = const {}})
      : _meta = meta;

  factory _$ApiResponseDataImpl.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$$ApiResponseDataImplFromJson(json, fromJsonT);

  @override
  final bool success;
  @override
  final String message;
  @override
  final T data;
  final Map<String, dynamic> _meta;
  @override
  @JsonKey()
  Map<String, dynamic> get meta {
    if (_meta is EqualUnmodifiableMapView) return _meta;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_meta);
  }

  @override
  String toString() {
    return 'ApiResponse<$T>(success: $success, message: $message, data: $data, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiResponseDataImpl<T> &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            const DeepCollectionEquality().equals(other._meta, _meta));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      success,
      message,
      const DeepCollectionEquality().hash(data),
      const DeepCollectionEquality().hash(_meta));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiResponseDataImplCopyWith<T, _$ApiResponseDataImpl<T>> get copyWith =>
      __$$ApiResponseDataImplCopyWithImpl<T, _$ApiResponseDataImpl<T>>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$ApiResponseDataImplToJson<T>(this, toJsonT);
  }
}

abstract class ApiResponseData<T> implements ApiResponse<T> {
  const factory ApiResponseData(
      {required final bool success,
      required final String message,
      required final T data,
      final Map<String, dynamic> meta}) = _$ApiResponseDataImpl<T>;

  factory ApiResponseData.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =
      _$ApiResponseDataImpl<T>.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  T get data;
  @override
  Map<String, dynamic> get meta;
  @override
  @JsonKey(ignore: true)
  _$$ApiResponseDataImplCopyWith<T, _$ApiResponseDataImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

ApiErrorResponse _$ApiErrorResponseFromJson(Map<String, dynamic> json) {
  return ApiErrorResponseData.fromJson(json);
}

/// @nodoc
mixin _$ApiErrorResponse {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String? get errorCode => throw _privateConstructorUsedError;
  Map<String, dynamic> get errors => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApiErrorResponseCopyWith<ApiErrorResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiErrorResponseCopyWith<$Res> {
  factory $ApiErrorResponseCopyWith(
          ApiErrorResponse value, $Res Function(ApiErrorResponse) then) =
      _$ApiErrorResponseCopyWithImpl<$Res, ApiErrorResponse>;
  @useResult
  $Res call(
      {bool success,
      String message,
      String? errorCode,
      Map<String, dynamic> errors});
}

/// @nodoc
class _$ApiErrorResponseCopyWithImpl<$Res, $Val extends ApiErrorResponse>
    implements $ApiErrorResponseCopyWith<$Res> {
  _$ApiErrorResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? errorCode = freezed,
    Object? errors = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      errorCode: freezed == errorCode
          ? _value.errorCode
          : errorCode // ignore: cast_nullable_to_non_nullable
              as String?,
      errors: null == errors
          ? _value.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApiErrorResponseDataImplCopyWith<$Res>
    implements $ApiErrorResponseCopyWith<$Res> {
  factory _$$ApiErrorResponseDataImplCopyWith(_$ApiErrorResponseDataImpl value,
          $Res Function(_$ApiErrorResponseDataImpl) then) =
      __$$ApiErrorResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      String message,
      String? errorCode,
      Map<String, dynamic> errors});
}

/// @nodoc
class __$$ApiErrorResponseDataImplCopyWithImpl<$Res>
    extends _$ApiErrorResponseCopyWithImpl<$Res, _$ApiErrorResponseDataImpl>
    implements _$$ApiErrorResponseDataImplCopyWith<$Res> {
  __$$ApiErrorResponseDataImplCopyWithImpl(_$ApiErrorResponseDataImpl _value,
      $Res Function(_$ApiErrorResponseDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? errorCode = freezed,
    Object? errors = null,
  }) {
    return _then(_$ApiErrorResponseDataImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      errorCode: freezed == errorCode
          ? _value.errorCode
          : errorCode // ignore: cast_nullable_to_non_nullable
              as String?,
      errors: null == errors
          ? _value._errors
          : errors // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApiErrorResponseDataImpl implements ApiErrorResponseData {
  const _$ApiErrorResponseDataImpl(
      {required this.success,
      required this.message,
      this.errorCode,
      final Map<String, dynamic> errors = const {}})
      : _errors = errors;

  factory _$ApiErrorResponseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiErrorResponseDataImplFromJson(json);

  @override
  final bool success;
  @override
  final String message;
  @override
  final String? errorCode;
  final Map<String, dynamic> _errors;
  @override
  @JsonKey()
  Map<String, dynamic> get errors {
    if (_errors is EqualUnmodifiableMapView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_errors);
  }

  @override
  String toString() {
    return 'ApiErrorResponse(success: $success, message: $message, errorCode: $errorCode, errors: $errors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiErrorResponseDataImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.errorCode, errorCode) ||
                other.errorCode == errorCode) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, message, errorCode,
      const DeepCollectionEquality().hash(_errors));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiErrorResponseDataImplCopyWith<_$ApiErrorResponseDataImpl>
      get copyWith =>
          __$$ApiErrorResponseDataImplCopyWithImpl<_$ApiErrorResponseDataImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiErrorResponseDataImplToJson(
      this,
    );
  }
}

abstract class ApiErrorResponseData implements ApiErrorResponse {
  const factory ApiErrorResponseData(
      {required final bool success,
      required final String message,
      final String? errorCode,
      final Map<String, dynamic> errors}) = _$ApiErrorResponseDataImpl;

  factory ApiErrorResponseData.fromJson(Map<String, dynamic> json) =
      _$ApiErrorResponseDataImpl.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  String? get errorCode;
  @override
  Map<String, dynamic> get errors;
  @override
  @JsonKey(ignore: true)
  _$$ApiErrorResponseDataImplCopyWith<_$ApiErrorResponseDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PaginationMeta _$PaginationMetaFromJson(Map<String, dynamic> json) {
  return PaginationMetaData.fromJson(json);
}

/// @nodoc
mixin _$PaginationMeta {
  int get currentPage => throw _privateConstructorUsedError;
  int get perPage => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get lastPage => throw _privateConstructorUsedError;
  List<String> get filters => throw _privateConstructorUsedError;
  DateTime? get serverTime => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaginationMetaCopyWith<PaginationMeta> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginationMetaCopyWith<$Res> {
  factory $PaginationMetaCopyWith(
          PaginationMeta value, $Res Function(PaginationMeta) then) =
      _$PaginationMetaCopyWithImpl<$Res, PaginationMeta>;
  @useResult
  $Res call(
      {int currentPage,
      int perPage,
      int total,
      int lastPage,
      List<String> filters,
      DateTime? serverTime});
}

/// @nodoc
class _$PaginationMetaCopyWithImpl<$Res, $Val extends PaginationMeta>
    implements $PaginationMetaCopyWith<$Res> {
  _$PaginationMetaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPage = null,
    Object? perPage = null,
    Object? total = null,
    Object? lastPage = null,
    Object? filters = null,
    Object? serverTime = freezed,
  }) {
    return _then(_value.copyWith(
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
      filters: null == filters
          ? _value.filters
          : filters // ignore: cast_nullable_to_non_nullable
              as List<String>,
      serverTime: freezed == serverTime
          ? _value.serverTime
          : serverTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaginationMetaDataImplCopyWith<$Res>
    implements $PaginationMetaCopyWith<$Res> {
  factory _$$PaginationMetaDataImplCopyWith(_$PaginationMetaDataImpl value,
          $Res Function(_$PaginationMetaDataImpl) then) =
      __$$PaginationMetaDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int currentPage,
      int perPage,
      int total,
      int lastPage,
      List<String> filters,
      DateTime? serverTime});
}

/// @nodoc
class __$$PaginationMetaDataImplCopyWithImpl<$Res>
    extends _$PaginationMetaCopyWithImpl<$Res, _$PaginationMetaDataImpl>
    implements _$$PaginationMetaDataImplCopyWith<$Res> {
  __$$PaginationMetaDataImplCopyWithImpl(_$PaginationMetaDataImpl _value,
      $Res Function(_$PaginationMetaDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPage = null,
    Object? perPage = null,
    Object? total = null,
    Object? lastPage = null,
    Object? filters = null,
    Object? serverTime = freezed,
  }) {
    return _then(_$PaginationMetaDataImpl(
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
      filters: null == filters
          ? _value._filters
          : filters // ignore: cast_nullable_to_non_nullable
              as List<String>,
      serverTime: freezed == serverTime
          ? _value.serverTime
          : serverTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaginationMetaDataImpl implements PaginationMetaData {
  const _$PaginationMetaDataImpl(
      {required this.currentPage,
      required this.perPage,
      required this.total,
      required this.lastPage,
      final List<String> filters = const [],
      this.serverTime})
      : _filters = filters;

  factory _$PaginationMetaDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaginationMetaDataImplFromJson(json);

  @override
  final int currentPage;
  @override
  final int perPage;
  @override
  final int total;
  @override
  final int lastPage;
  final List<String> _filters;
  @override
  @JsonKey()
  List<String> get filters {
    if (_filters is EqualUnmodifiableListView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filters);
  }

  @override
  final DateTime? serverTime;

  @override
  String toString() {
    return 'PaginationMeta(currentPage: $currentPage, perPage: $perPage, total: $total, lastPage: $lastPage, filters: $filters, serverTime: $serverTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginationMetaDataImpl &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.perPage, perPage) || other.perPage == perPage) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage) &&
            const DeepCollectionEquality().equals(other._filters, _filters) &&
            (identical(other.serverTime, serverTime) ||
                other.serverTime == serverTime));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, currentPage, perPage, total,
      lastPage, const DeepCollectionEquality().hash(_filters), serverTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginationMetaDataImplCopyWith<_$PaginationMetaDataImpl> get copyWith =>
      __$$PaginationMetaDataImplCopyWithImpl<_$PaginationMetaDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaginationMetaDataImplToJson(
      this,
    );
  }
}

abstract class PaginationMetaData implements PaginationMeta {
  const factory PaginationMetaData(
      {required final int currentPage,
      required final int perPage,
      required final int total,
      required final int lastPage,
      final List<String> filters,
      final DateTime? serverTime}) = _$PaginationMetaDataImpl;

  factory PaginationMetaData.fromJson(Map<String, dynamic> json) =
      _$PaginationMetaDataImpl.fromJson;

  @override
  int get currentPage;
  @override
  int get perPage;
  @override
  int get total;
  @override
  int get lastPage;
  @override
  List<String> get filters;
  @override
  DateTime? get serverTime;
  @override
  @JsonKey(ignore: true)
  _$$PaginationMetaDataImplCopyWith<_$PaginationMetaDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaginatedApiResponse<T> _$PaginatedApiResponseFromJson<T>(
    Map<String, dynamic> json, T Function(Object?) fromJsonT) {
  return PaginatedApiResponseData<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$PaginatedApiResponse<T> {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<T> get data => throw _privateConstructorUsedError;
  PaginationMeta get meta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaginatedApiResponseCopyWith<T, PaginatedApiResponse<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginatedApiResponseCopyWith<T, $Res> {
  factory $PaginatedApiResponseCopyWith(PaginatedApiResponse<T> value,
          $Res Function(PaginatedApiResponse<T>) then) =
      _$PaginatedApiResponseCopyWithImpl<T, $Res, PaginatedApiResponse<T>>;
  @useResult
  $Res call({bool success, String message, List<T> data, PaginationMeta meta});

  $PaginationMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$PaginatedApiResponseCopyWithImpl<T, $Res,
        $Val extends PaginatedApiResponse<T>>
    implements $PaginatedApiResponseCopyWith<T, $Res> {
  _$PaginatedApiResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<T>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as PaginationMeta,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PaginationMetaCopyWith<$Res> get meta {
    return $PaginationMetaCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaginatedApiResponseDataImplCopyWith<T, $Res>
    implements $PaginatedApiResponseCopyWith<T, $Res> {
  factory _$$PaginatedApiResponseDataImplCopyWith(
          _$PaginatedApiResponseDataImpl<T> value,
          $Res Function(_$PaginatedApiResponseDataImpl<T>) then) =
      __$$PaginatedApiResponseDataImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({bool success, String message, List<T> data, PaginationMeta meta});

  @override
  $PaginationMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$$PaginatedApiResponseDataImplCopyWithImpl<T, $Res>
    extends _$PaginatedApiResponseCopyWithImpl<T, $Res,
        _$PaginatedApiResponseDataImpl<T>>
    implements _$$PaginatedApiResponseDataImplCopyWith<T, $Res> {
  __$$PaginatedApiResponseDataImplCopyWithImpl(
      _$PaginatedApiResponseDataImpl<T> _value,
      $Res Function(_$PaginatedApiResponseDataImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_$PaginatedApiResponseDataImpl<T>(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<T>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as PaginationMeta,
    ));
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _$PaginatedApiResponseDataImpl<T> implements PaginatedApiResponseData<T> {
  const _$PaginatedApiResponseDataImpl(
      {required this.success,
      required this.message,
      required final List<T> data,
      required this.meta})
      : _data = data;

  factory _$PaginatedApiResponseDataImpl.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$$PaginatedApiResponseDataImplFromJson(json, fromJsonT);

  @override
  final bool success;
  @override
  final String message;
  final List<T> _data;
  @override
  List<T> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final PaginationMeta meta;

  @override
  String toString() {
    return 'PaginatedApiResponse<$T>(success: $success, message: $message, data: $data, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginatedApiResponseDataImpl<T> &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, message,
      const DeepCollectionEquality().hash(_data), meta);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginatedApiResponseDataImplCopyWith<T, _$PaginatedApiResponseDataImpl<T>>
      get copyWith => __$$PaginatedApiResponseDataImplCopyWithImpl<T,
          _$PaginatedApiResponseDataImpl<T>>(this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$PaginatedApiResponseDataImplToJson<T>(this, toJsonT);
  }
}

abstract class PaginatedApiResponseData<T> implements PaginatedApiResponse<T> {
  const factory PaginatedApiResponseData(
      {required final bool success,
      required final String message,
      required final List<T> data,
      required final PaginationMeta meta}) = _$PaginatedApiResponseDataImpl<T>;

  factory PaginatedApiResponseData.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =
      _$PaginatedApiResponseDataImpl<T>.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  List<T> get data;
  @override
  PaginationMeta get meta;
  @override
  @JsonKey(ignore: true)
  _$$PaginatedApiResponseDataImplCopyWith<T, _$PaginatedApiResponseDataImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}

ListApiResponse<T> _$ListApiResponseFromJson<T>(
    Map<String, dynamic> json, T Function(Object?) fromJsonT) {
  return ListApiResponseData<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$ListApiResponse<T> {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<T> get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListApiResponseCopyWith<T, ListApiResponse<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListApiResponseCopyWith<T, $Res> {
  factory $ListApiResponseCopyWith(
          ListApiResponse<T> value, $Res Function(ListApiResponse<T>) then) =
      _$ListApiResponseCopyWithImpl<T, $Res, ListApiResponse<T>>;
  @useResult
  $Res call({bool success, String message, List<T> data});
}

/// @nodoc
class _$ListApiResponseCopyWithImpl<T, $Res, $Val extends ListApiResponse<T>>
    implements $ListApiResponseCopyWith<T, $Res> {
  _$ListApiResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<T>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListApiResponseDataImplCopyWith<T, $Res>
    implements $ListApiResponseCopyWith<T, $Res> {
  factory _$$ListApiResponseDataImplCopyWith(_$ListApiResponseDataImpl<T> value,
          $Res Function(_$ListApiResponseDataImpl<T>) then) =
      __$$ListApiResponseDataImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({bool success, String message, List<T> data});
}

/// @nodoc
class __$$ListApiResponseDataImplCopyWithImpl<T, $Res>
    extends _$ListApiResponseCopyWithImpl<T, $Res, _$ListApiResponseDataImpl<T>>
    implements _$$ListApiResponseDataImplCopyWith<T, $Res> {
  __$$ListApiResponseDataImplCopyWithImpl(_$ListApiResponseDataImpl<T> _value,
      $Res Function(_$ListApiResponseDataImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$ListApiResponseDataImpl<T>(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<T>,
    ));
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _$ListApiResponseDataImpl<T> implements ListApiResponseData<T> {
  const _$ListApiResponseDataImpl(
      {required this.success,
      required this.message,
      required final List<T> data})
      : _data = data;

  factory _$ListApiResponseDataImpl.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$$ListApiResponseDataImplFromJson(json, fromJsonT);

  @override
  final bool success;
  @override
  final String message;
  final List<T> _data;
  @override
  List<T> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'ListApiResponse<$T>(success: $success, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListApiResponseDataImpl<T> &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, message,
      const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListApiResponseDataImplCopyWith<T, _$ListApiResponseDataImpl<T>>
      get copyWith => __$$ListApiResponseDataImplCopyWithImpl<T,
          _$ListApiResponseDataImpl<T>>(this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$ListApiResponseDataImplToJson<T>(this, toJsonT);
  }
}

abstract class ListApiResponseData<T> implements ListApiResponse<T> {
  const factory ListApiResponseData(
      {required final bool success,
      required final String message,
      required final List<T> data}) = _$ListApiResponseDataImpl<T>;

  factory ListApiResponseData.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =
      _$ListApiResponseDataImpl<T>.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  List<T> get data;
  @override
  @JsonKey(ignore: true)
  _$$ListApiResponseDataImplCopyWith<T, _$ListApiResponseDataImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}
