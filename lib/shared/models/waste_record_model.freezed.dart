// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'waste_record_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WasteRecordModel _$WasteRecordModelFromJson(Map<String, dynamic> json) {
  return WasteRecordModelData.fromJson(json);
}

/// @nodoc
mixin _$WasteRecordModel {
  String get id => throw _privateConstructorUsedError;
  String get recordNumber => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  WasteType get wasteType => throw _privateConstructorUsedError;
  User get createdBy => throw _privateConstructorUsedError;
  User? get submittedBy => throw _privateConstructorUsedError;
  User? get approvedBy => throw _privateConstructorUsedError;
  DateTime? get submittedAt => throw _privateConstructorUsedError;
  DateTime? get approvedAt => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  List<String> get allowedActions => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WasteRecordModelCopyWith<WasteRecordModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WasteRecordModelCopyWith<$Res> {
  factory $WasteRecordModelCopyWith(
          WasteRecordModel value, $Res Function(WasteRecordModel) then) =
      _$WasteRecordModelCopyWithImpl<$Res, WasteRecordModel>;
  @useResult
  $Res call(
      {String id,
      String recordNumber,
      DateTime date,
      String status,
      double quantity,
      String unit,
      String source,
      String? description,
      String? notes,
      WasteType wasteType,
      User createdBy,
      User? submittedBy,
      User? approvedBy,
      DateTime? submittedAt,
      DateTime? approvedAt,
      DateTime createdAt,
      DateTime updatedAt,
      List<String> allowedActions});

  $WasteTypeCopyWith<$Res> get wasteType;
  $UserCopyWith<$Res> get createdBy;
  $UserCopyWith<$Res>? get submittedBy;
  $UserCopyWith<$Res>? get approvedBy;
}

/// @nodoc
class _$WasteRecordModelCopyWithImpl<$Res, $Val extends WasteRecordModel>
    implements $WasteRecordModelCopyWith<$Res> {
  _$WasteRecordModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? recordNumber = null,
    Object? date = null,
    Object? status = null,
    Object? quantity = null,
    Object? unit = null,
    Object? source = null,
    Object? description = freezed,
    Object? notes = freezed,
    Object? wasteType = null,
    Object? createdBy = null,
    Object? submittedBy = freezed,
    Object? approvedBy = freezed,
    Object? submittedAt = freezed,
    Object? approvedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? allowedActions = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      recordNumber: null == recordNumber
          ? _value.recordNumber
          : recordNumber // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      wasteType: null == wasteType
          ? _value.wasteType
          : wasteType // ignore: cast_nullable_to_non_nullable
              as WasteType,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as User,
      submittedBy: freezed == submittedBy
          ? _value.submittedBy
          : submittedBy // ignore: cast_nullable_to_non_nullable
              as User?,
      approvedBy: freezed == approvedBy
          ? _value.approvedBy
          : approvedBy // ignore: cast_nullable_to_non_nullable
              as User?,
      submittedAt: freezed == submittedAt
          ? _value.submittedAt
          : submittedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      approvedAt: freezed == approvedAt
          ? _value.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      allowedActions: null == allowedActions
          ? _value.allowedActions
          : allowedActions // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $WasteTypeCopyWith<$Res> get wasteType {
    return $WasteTypeCopyWith<$Res>(_value.wasteType, (value) {
      return _then(_value.copyWith(wasteType: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get createdBy {
    return $UserCopyWith<$Res>(_value.createdBy, (value) {
      return _then(_value.copyWith(createdBy: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get submittedBy {
    if (_value.submittedBy == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.submittedBy!, (value) {
      return _then(_value.copyWith(submittedBy: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get approvedBy {
    if (_value.approvedBy == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.approvedBy!, (value) {
      return _then(_value.copyWith(approvedBy: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WasteRecordModelDataImplCopyWith<$Res>
    implements $WasteRecordModelCopyWith<$Res> {
  factory _$$WasteRecordModelDataImplCopyWith(_$WasteRecordModelDataImpl value,
          $Res Function(_$WasteRecordModelDataImpl) then) =
      __$$WasteRecordModelDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String recordNumber,
      DateTime date,
      String status,
      double quantity,
      String unit,
      String source,
      String? description,
      String? notes,
      WasteType wasteType,
      User createdBy,
      User? submittedBy,
      User? approvedBy,
      DateTime? submittedAt,
      DateTime? approvedAt,
      DateTime createdAt,
      DateTime updatedAt,
      List<String> allowedActions});

  @override
  $WasteTypeCopyWith<$Res> get wasteType;
  @override
  $UserCopyWith<$Res> get createdBy;
  @override
  $UserCopyWith<$Res>? get submittedBy;
  @override
  $UserCopyWith<$Res>? get approvedBy;
}

/// @nodoc
class __$$WasteRecordModelDataImplCopyWithImpl<$Res>
    extends _$WasteRecordModelCopyWithImpl<$Res, _$WasteRecordModelDataImpl>
    implements _$$WasteRecordModelDataImplCopyWith<$Res> {
  __$$WasteRecordModelDataImplCopyWithImpl(_$WasteRecordModelDataImpl _value,
      $Res Function(_$WasteRecordModelDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? recordNumber = null,
    Object? date = null,
    Object? status = null,
    Object? quantity = null,
    Object? unit = null,
    Object? source = null,
    Object? description = freezed,
    Object? notes = freezed,
    Object? wasteType = null,
    Object? createdBy = null,
    Object? submittedBy = freezed,
    Object? approvedBy = freezed,
    Object? submittedAt = freezed,
    Object? approvedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? allowedActions = null,
  }) {
    return _then(_$WasteRecordModelDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      recordNumber: null == recordNumber
          ? _value.recordNumber
          : recordNumber // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      wasteType: null == wasteType
          ? _value.wasteType
          : wasteType // ignore: cast_nullable_to_non_nullable
              as WasteType,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as User,
      submittedBy: freezed == submittedBy
          ? _value.submittedBy
          : submittedBy // ignore: cast_nullable_to_non_nullable
              as User?,
      approvedBy: freezed == approvedBy
          ? _value.approvedBy
          : approvedBy // ignore: cast_nullable_to_non_nullable
              as User?,
      submittedAt: freezed == submittedAt
          ? _value.submittedAt
          : submittedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      approvedAt: freezed == approvedAt
          ? _value.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      allowedActions: null == allowedActions
          ? _value._allowedActions
          : allowedActions // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WasteRecordModelDataImpl implements WasteRecordModelData {
  const _$WasteRecordModelDataImpl(
      {required this.id,
      required this.recordNumber,
      required this.date,
      required this.status,
      required this.quantity,
      required this.unit,
      required this.source,
      this.description,
      this.notes,
      required this.wasteType,
      required this.createdBy,
      this.submittedBy,
      this.approvedBy,
      this.submittedAt,
      this.approvedAt,
      required this.createdAt,
      required this.updatedAt,
      required final List<String> allowedActions})
      : _allowedActions = allowedActions;

  factory _$WasteRecordModelDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$WasteRecordModelDataImplFromJson(json);

  @override
  final String id;
  @override
  final String recordNumber;
  @override
  final DateTime date;
  @override
  final String status;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final String source;
  @override
  final String? description;
  @override
  final String? notes;
  @override
  final WasteType wasteType;
  @override
  final User createdBy;
  @override
  final User? submittedBy;
  @override
  final User? approvedBy;
  @override
  final DateTime? submittedAt;
  @override
  final DateTime? approvedAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  final List<String> _allowedActions;
  @override
  List<String> get allowedActions {
    if (_allowedActions is EqualUnmodifiableListView) return _allowedActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allowedActions);
  }

  @override
  String toString() {
    return 'WasteRecordModel(id: $id, recordNumber: $recordNumber, date: $date, status: $status, quantity: $quantity, unit: $unit, source: $source, description: $description, notes: $notes, wasteType: $wasteType, createdBy: $createdBy, submittedBy: $submittedBy, approvedBy: $approvedBy, submittedAt: $submittedAt, approvedAt: $approvedAt, createdAt: $createdAt, updatedAt: $updatedAt, allowedActions: $allowedActions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WasteRecordModelDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.recordNumber, recordNumber) ||
                other.recordNumber == recordNumber) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.wasteType, wasteType) ||
                other.wasteType == wasteType) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.submittedBy, submittedBy) ||
                other.submittedBy == submittedBy) &&
            (identical(other.approvedBy, approvedBy) ||
                other.approvedBy == approvedBy) &&
            (identical(other.submittedAt, submittedAt) ||
                other.submittedAt == submittedAt) &&
            (identical(other.approvedAt, approvedAt) ||
                other.approvedAt == approvedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality()
                .equals(other._allowedActions, _allowedActions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      recordNumber,
      date,
      status,
      quantity,
      unit,
      source,
      description,
      notes,
      wasteType,
      createdBy,
      submittedBy,
      approvedBy,
      submittedAt,
      approvedAt,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_allowedActions));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WasteRecordModelDataImplCopyWith<_$WasteRecordModelDataImpl>
      get copyWith =>
          __$$WasteRecordModelDataImplCopyWithImpl<_$WasteRecordModelDataImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WasteRecordModelDataImplToJson(
      this,
    );
  }
}

abstract class WasteRecordModelData implements WasteRecordModel {
  const factory WasteRecordModelData(
      {required final String id,
      required final String recordNumber,
      required final DateTime date,
      required final String status,
      required final double quantity,
      required final String unit,
      required final String source,
      final String? description,
      final String? notes,
      required final WasteType wasteType,
      required final User createdBy,
      final User? submittedBy,
      final User? approvedBy,
      final DateTime? submittedAt,
      final DateTime? approvedAt,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      required final List<String> allowedActions}) = _$WasteRecordModelDataImpl;

  factory WasteRecordModelData.fromJson(Map<String, dynamic> json) =
      _$WasteRecordModelDataImpl.fromJson;

  @override
  String get id;
  @override
  String get recordNumber;
  @override
  DateTime get date;
  @override
  String get status;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  String get source;
  @override
  String? get description;
  @override
  String? get notes;
  @override
  WasteType get wasteType;
  @override
  User get createdBy;
  @override
  User? get submittedBy;
  @override
  User? get approvedBy;
  @override
  DateTime? get submittedAt;
  @override
  DateTime? get approvedAt;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  List<String> get allowedActions;
  @override
  @JsonKey(ignore: true)
  _$$WasteRecordModelDataImplCopyWith<_$WasteRecordModelDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CreateWasteRecordRequest _$CreateWasteRecordRequestFromJson(
    Map<String, dynamic> json) {
  return CreateWasteRecordRequestData.fromJson(json);
}

/// @nodoc
mixin _$CreateWasteRecordRequest {
  DateTime get date => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String get wasteTypeId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateWasteRecordRequestCopyWith<CreateWasteRecordRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateWasteRecordRequestCopyWith<$Res> {
  factory $CreateWasteRecordRequestCopyWith(CreateWasteRecordRequest value,
          $Res Function(CreateWasteRecordRequest) then) =
      _$CreateWasteRecordRequestCopyWithImpl<$Res, CreateWasteRecordRequest>;
  @useResult
  $Res call(
      {DateTime date,
      double quantity,
      String unit,
      String source,
      String? description,
      String? notes,
      String wasteTypeId});
}

/// @nodoc
class _$CreateWasteRecordRequestCopyWithImpl<$Res,
        $Val extends CreateWasteRecordRequest>
    implements $CreateWasteRecordRequestCopyWith<$Res> {
  _$CreateWasteRecordRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? quantity = null,
    Object? unit = null,
    Object? source = null,
    Object? description = freezed,
    Object? notes = freezed,
    Object? wasteTypeId = null,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      wasteTypeId: null == wasteTypeId
          ? _value.wasteTypeId
          : wasteTypeId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateWasteRecordRequestDataImplCopyWith<$Res>
    implements $CreateWasteRecordRequestCopyWith<$Res> {
  factory _$$CreateWasteRecordRequestDataImplCopyWith(
          _$CreateWasteRecordRequestDataImpl value,
          $Res Function(_$CreateWasteRecordRequestDataImpl) then) =
      __$$CreateWasteRecordRequestDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime date,
      double quantity,
      String unit,
      String source,
      String? description,
      String? notes,
      String wasteTypeId});
}

/// @nodoc
class __$$CreateWasteRecordRequestDataImplCopyWithImpl<$Res>
    extends _$CreateWasteRecordRequestCopyWithImpl<$Res,
        _$CreateWasteRecordRequestDataImpl>
    implements _$$CreateWasteRecordRequestDataImplCopyWith<$Res> {
  __$$CreateWasteRecordRequestDataImplCopyWithImpl(
      _$CreateWasteRecordRequestDataImpl _value,
      $Res Function(_$CreateWasteRecordRequestDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? quantity = null,
    Object? unit = null,
    Object? source = null,
    Object? description = freezed,
    Object? notes = freezed,
    Object? wasteTypeId = null,
  }) {
    return _then(_$CreateWasteRecordRequestDataImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      wasteTypeId: null == wasteTypeId
          ? _value.wasteTypeId
          : wasteTypeId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateWasteRecordRequestDataImpl
    implements CreateWasteRecordRequestData {
  const _$CreateWasteRecordRequestDataImpl(
      {required this.date,
      required this.quantity,
      required this.unit,
      required this.source,
      this.description,
      this.notes,
      required this.wasteTypeId});

  factory _$CreateWasteRecordRequestDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CreateWasteRecordRequestDataImplFromJson(json);

  @override
  final DateTime date;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final String source;
  @override
  final String? description;
  @override
  final String? notes;
  @override
  final String wasteTypeId;

  @override
  String toString() {
    return 'CreateWasteRecordRequest(date: $date, quantity: $quantity, unit: $unit, source: $source, description: $description, notes: $notes, wasteTypeId: $wasteTypeId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateWasteRecordRequestDataImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.wasteTypeId, wasteTypeId) ||
                other.wasteTypeId == wasteTypeId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, date, quantity, unit, source,
      description, notes, wasteTypeId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateWasteRecordRequestDataImplCopyWith<
          _$CreateWasteRecordRequestDataImpl>
      get copyWith => __$$CreateWasteRecordRequestDataImplCopyWithImpl<
          _$CreateWasteRecordRequestDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateWasteRecordRequestDataImplToJson(
      this,
    );
  }
}

abstract class CreateWasteRecordRequestData
    implements CreateWasteRecordRequest {
  const factory CreateWasteRecordRequestData(
      {required final DateTime date,
      required final double quantity,
      required final String unit,
      required final String source,
      final String? description,
      final String? notes,
      required final String wasteTypeId}) = _$CreateWasteRecordRequestDataImpl;

  factory CreateWasteRecordRequestData.fromJson(Map<String, dynamic> json) =
      _$CreateWasteRecordRequestDataImpl.fromJson;

  @override
  DateTime get date;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  String get source;
  @override
  String? get description;
  @override
  String? get notes;
  @override
  String get wasteTypeId;
  @override
  @JsonKey(ignore: true)
  _$$CreateWasteRecordRequestDataImplCopyWith<
          _$CreateWasteRecordRequestDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UpdateWasteRecordRequest _$UpdateWasteRecordRequestFromJson(
    Map<String, dynamic> json) {
  return UpdateWasteRecordRequestData.fromJson(json);
}

/// @nodoc
mixin _$UpdateWasteRecordRequest {
  DateTime? get date => throw _privateConstructorUsedError;
  double? get quantity => throw _privateConstructorUsedError;
  String? get unit => throw _privateConstructorUsedError;
  String? get source => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get wasteTypeId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateWasteRecordRequestCopyWith<UpdateWasteRecordRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateWasteRecordRequestCopyWith<$Res> {
  factory $UpdateWasteRecordRequestCopyWith(UpdateWasteRecordRequest value,
          $Res Function(UpdateWasteRecordRequest) then) =
      _$UpdateWasteRecordRequestCopyWithImpl<$Res, UpdateWasteRecordRequest>;
  @useResult
  $Res call(
      {DateTime? date,
      double? quantity,
      String? unit,
      String? source,
      String? description,
      String? notes,
      String? wasteTypeId});
}

/// @nodoc
class _$UpdateWasteRecordRequestCopyWithImpl<$Res,
        $Val extends UpdateWasteRecordRequest>
    implements $UpdateWasteRecordRequestCopyWith<$Res> {
  _$UpdateWasteRecordRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? quantity = freezed,
    Object? unit = freezed,
    Object? source = freezed,
    Object? description = freezed,
    Object? notes = freezed,
    Object? wasteTypeId = freezed,
  }) {
    return _then(_value.copyWith(
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
      unit: freezed == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String?,
      source: freezed == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      wasteTypeId: freezed == wasteTypeId
          ? _value.wasteTypeId
          : wasteTypeId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateWasteRecordRequestDataImplCopyWith<$Res>
    implements $UpdateWasteRecordRequestCopyWith<$Res> {
  factory _$$UpdateWasteRecordRequestDataImplCopyWith(
          _$UpdateWasteRecordRequestDataImpl value,
          $Res Function(_$UpdateWasteRecordRequestDataImpl) then) =
      __$$UpdateWasteRecordRequestDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime? date,
      double? quantity,
      String? unit,
      String? source,
      String? description,
      String? notes,
      String? wasteTypeId});
}

/// @nodoc
class __$$UpdateWasteRecordRequestDataImplCopyWithImpl<$Res>
    extends _$UpdateWasteRecordRequestCopyWithImpl<$Res,
        _$UpdateWasteRecordRequestDataImpl>
    implements _$$UpdateWasteRecordRequestDataImplCopyWith<$Res> {
  __$$UpdateWasteRecordRequestDataImplCopyWithImpl(
      _$UpdateWasteRecordRequestDataImpl _value,
      $Res Function(_$UpdateWasteRecordRequestDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? quantity = freezed,
    Object? unit = freezed,
    Object? source = freezed,
    Object? description = freezed,
    Object? notes = freezed,
    Object? wasteTypeId = freezed,
  }) {
    return _then(_$UpdateWasteRecordRequestDataImpl(
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
      unit: freezed == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String?,
      source: freezed == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      wasteTypeId: freezed == wasteTypeId
          ? _value.wasteTypeId
          : wasteTypeId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateWasteRecordRequestDataImpl
    implements UpdateWasteRecordRequestData {
  const _$UpdateWasteRecordRequestDataImpl(
      {this.date,
      this.quantity,
      this.unit,
      this.source,
      this.description,
      this.notes,
      this.wasteTypeId});

  factory _$UpdateWasteRecordRequestDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UpdateWasteRecordRequestDataImplFromJson(json);

  @override
  final DateTime? date;
  @override
  final double? quantity;
  @override
  final String? unit;
  @override
  final String? source;
  @override
  final String? description;
  @override
  final String? notes;
  @override
  final String? wasteTypeId;

  @override
  String toString() {
    return 'UpdateWasteRecordRequest(date: $date, quantity: $quantity, unit: $unit, source: $source, description: $description, notes: $notes, wasteTypeId: $wasteTypeId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateWasteRecordRequestDataImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.wasteTypeId, wasteTypeId) ||
                other.wasteTypeId == wasteTypeId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, date, quantity, unit, source,
      description, notes, wasteTypeId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateWasteRecordRequestDataImplCopyWith<
          _$UpdateWasteRecordRequestDataImpl>
      get copyWith => __$$UpdateWasteRecordRequestDataImplCopyWithImpl<
          _$UpdateWasteRecordRequestDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateWasteRecordRequestDataImplToJson(
      this,
    );
  }
}

abstract class UpdateWasteRecordRequestData
    implements UpdateWasteRecordRequest {
  const factory UpdateWasteRecordRequestData(
      {final DateTime? date,
      final double? quantity,
      final String? unit,
      final String? source,
      final String? description,
      final String? notes,
      final String? wasteTypeId}) = _$UpdateWasteRecordRequestDataImpl;

  factory UpdateWasteRecordRequestData.fromJson(Map<String, dynamic> json) =
      _$UpdateWasteRecordRequestDataImpl.fromJson;

  @override
  DateTime? get date;
  @override
  double? get quantity;
  @override
  String? get unit;
  @override
  String? get source;
  @override
  String? get description;
  @override
  String? get notes;
  @override
  String? get wasteTypeId;
  @override
  @JsonKey(ignore: true)
  _$$UpdateWasteRecordRequestDataImplCopyWith<
          _$UpdateWasteRecordRequestDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

WasteRecordQueryParams _$WasteRecordQueryParamsFromJson(
    Map<String, dynamic> json) {
  return WasteRecordQueryParamsData.fromJson(json);
}

/// @nodoc
mixin _$WasteRecordQueryParams {
  String? get status => throw _privateConstructorUsedError;
  String? get search => throw _privateConstructorUsedError;
  int get perPage => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WasteRecordQueryParamsCopyWith<WasteRecordQueryParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WasteRecordQueryParamsCopyWith<$Res> {
  factory $WasteRecordQueryParamsCopyWith(WasteRecordQueryParams value,
          $Res Function(WasteRecordQueryParams) then) =
      _$WasteRecordQueryParamsCopyWithImpl<$Res, WasteRecordQueryParams>;
  @useResult
  $Res call({String? status, String? search, int perPage, int? page});
}

/// @nodoc
class _$WasteRecordQueryParamsCopyWithImpl<$Res,
        $Val extends WasteRecordQueryParams>
    implements $WasteRecordQueryParamsCopyWith<$Res> {
  _$WasteRecordQueryParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? search = freezed,
    Object? perPage = null,
    Object? page = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      search: freezed == search
          ? _value.search
          : search // ignore: cast_nullable_to_non_nullable
              as String?,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WasteRecordQueryParamsDataImplCopyWith<$Res>
    implements $WasteRecordQueryParamsCopyWith<$Res> {
  factory _$$WasteRecordQueryParamsDataImplCopyWith(
          _$WasteRecordQueryParamsDataImpl value,
          $Res Function(_$WasteRecordQueryParamsDataImpl) then) =
      __$$WasteRecordQueryParamsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? status, String? search, int perPage, int? page});
}

/// @nodoc
class __$$WasteRecordQueryParamsDataImplCopyWithImpl<$Res>
    extends _$WasteRecordQueryParamsCopyWithImpl<$Res,
        _$WasteRecordQueryParamsDataImpl>
    implements _$$WasteRecordQueryParamsDataImplCopyWith<$Res> {
  __$$WasteRecordQueryParamsDataImplCopyWithImpl(
      _$WasteRecordQueryParamsDataImpl _value,
      $Res Function(_$WasteRecordQueryParamsDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? search = freezed,
    Object? perPage = null,
    Object? page = freezed,
  }) {
    return _then(_$WasteRecordQueryParamsDataImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      search: freezed == search
          ? _value.search
          : search // ignore: cast_nullable_to_non_nullable
              as String?,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WasteRecordQueryParamsDataImpl implements WasteRecordQueryParamsData {
  const _$WasteRecordQueryParamsDataImpl(
      {this.status, this.search, this.perPage = 15, this.page});

  factory _$WasteRecordQueryParamsDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$WasteRecordQueryParamsDataImplFromJson(json);

  @override
  final String? status;
  @override
  final String? search;
  @override
  @JsonKey()
  final int perPage;
  @override
  final int? page;

  @override
  String toString() {
    return 'WasteRecordQueryParams(status: $status, search: $search, perPage: $perPage, page: $page)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WasteRecordQueryParamsDataImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.perPage, perPage) || other.perPage == perPage) &&
            (identical(other.page, page) || other.page == page));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, search, perPage, page);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WasteRecordQueryParamsDataImplCopyWith<_$WasteRecordQueryParamsDataImpl>
      get copyWith => __$$WasteRecordQueryParamsDataImplCopyWithImpl<
          _$WasteRecordQueryParamsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WasteRecordQueryParamsDataImplToJson(
      this,
    );
  }
}

abstract class WasteRecordQueryParamsData implements WasteRecordQueryParams {
  const factory WasteRecordQueryParamsData(
      {final String? status,
      final String? search,
      final int perPage,
      final int? page}) = _$WasteRecordQueryParamsDataImpl;

  factory WasteRecordQueryParamsData.fromJson(Map<String, dynamic> json) =
      _$WasteRecordQueryParamsDataImpl.fromJson;

  @override
  String? get status;
  @override
  String? get search;
  @override
  int get perPage;
  @override
  int? get page;
  @override
  @JsonKey(ignore: true)
  _$$WasteRecordQueryParamsDataImplCopyWith<_$WasteRecordQueryParamsDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

WasteRecordListResponse _$WasteRecordListResponseFromJson(
  Map<String, dynamic> json,
) {
  return WasteRecordListResponseData.fromJson(
    json,
  );
}

/// @nodoc
mixin _$WasteRecordListResponse {
  List<WasteRecordModel> get data => throw _privateConstructorUsedError;
  PaginationMeta get meta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WasteRecordListResponseCopyWith<WasteRecordListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WasteRecordListResponseCopyWith<$Res> {
  factory $WasteRecordListResponseCopyWith(WasteRecordListResponse value,
          $Res Function(WasteRecordListResponse) then) =
      _$WasteRecordListResponseCopyWithImpl<$Res, WasteRecordListResponse>;
  @useResult
  $Res call({List<WasteRecordModel> data, PaginationMeta meta});

  $PaginationMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$WasteRecordListResponseCopyWithImpl<$Res,
        $Val extends WasteRecordListResponse>
    implements $WasteRecordListResponseCopyWith<$Res> {
  _$WasteRecordListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<WasteRecordModel>,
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
abstract class _$$WasteRecordListResponseDataImplCopyWith<$Res>
    implements $WasteRecordListResponseCopyWith<$Res> {
  factory _$$WasteRecordListResponseDataImplCopyWith(
          _$WasteRecordListResponseDataImpl value,
          $Res Function(_$WasteRecordListResponseDataImpl) then) =
      __$$WasteRecordListResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WasteRecordModel> data, PaginationMeta meta});

  @override
  $PaginationMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$$WasteRecordListResponseDataImplCopyWithImpl<$Res>
    extends _$WasteRecordListResponseCopyWithImpl<$Res,
        _$WasteRecordListResponseDataImpl>
    implements _$$WasteRecordListResponseDataImplCopyWith<$Res> {
  __$$WasteRecordListResponseDataImplCopyWithImpl(
      _$WasteRecordListResponseDataImpl _value,
      $Res Function(_$WasteRecordListResponseDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_$WasteRecordListResponseDataImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<WasteRecordModel>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as PaginationMeta,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WasteRecordListResponseDataImpl implements WasteRecordListResponseData {
  const _$WasteRecordListResponseDataImpl(
      {required final List<WasteRecordModel> data, required this.meta})
      : _data = data;

  factory _$WasteRecordListResponseDataImpl.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$$WasteRecordListResponseDataImplFromJson(
        json,
      );

  final List<WasteRecordModel> _data;
  @override
  List<WasteRecordModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final PaginationMeta meta;

  @override
  String toString() {
    return 'WasteRecordListResponse(data: $data, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WasteRecordListResponseDataImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), meta);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WasteRecordListResponseDataImplCopyWith<_$WasteRecordListResponseDataImpl>
      get copyWith => __$$WasteRecordListResponseDataImplCopyWithImpl<
          _$WasteRecordListResponseDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WasteRecordListResponseDataImplToJson(
      this,
    );
  }
}

abstract class WasteRecordListResponseData implements WasteRecordListResponse {
  const factory WasteRecordListResponseData(
      {required final List<WasteRecordModel> data,
      required final PaginationMeta meta}) = _$WasteRecordListResponseDataImpl;

  factory WasteRecordListResponseData.fromJson(
    Map<String, dynamic> json,
  ) = _$WasteRecordListResponseDataImpl.fromJson;

  @override
  List<WasteRecordModel> get data;
  @override
  PaginationMeta get meta;
  @override
  @JsonKey(ignore: true)
  _$$WasteRecordListResponseDataImplCopyWith<_$WasteRecordListResponseDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
