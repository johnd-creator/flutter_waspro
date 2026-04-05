// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transportation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransportationModel _$TransportationModelFromJson(Map<String, dynamic> json) {
  return TransportationModelData.fromJson(json);
}

/// @nodoc
mixin _$TransportationModel {
  String get id => throw _privateConstructorUsedError;
  String get transportationNumber => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  WasteRecordForTransportation get wasteRecord =>
      throw _privateConstructorUsedError;
  Vendor get vendor => throw _privateConstructorUsedError;
  User get createdBy => throw _privateConstructorUsedError;
  User? get dispatchedBy => throw _privateConstructorUsedError;
  User? get deliveredBy => throw _privateConstructorUsedError;
  DateTime? get dispatchedAt => throw _privateConstructorUsedError;
  DateTime? get deliveredAt => throw _privateConstructorUsedError;
  DateTime? get cancelledAt => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  List<String> get allowedActions => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransportationModelCopyWith<TransportationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransportationModelCopyWith<$Res> {
  factory $TransportationModelCopyWith(
          TransportationModel value, $Res Function(TransportationModel) then) =
      _$TransportationModelCopyWithImpl<$Res, TransportationModel>;
  @useResult
  $Res call(
      {String id,
      String transportationNumber,
      DateTime date,
      String status,
      double quantity,
      String unit,
      WasteRecordForTransportation wasteRecord,
      Vendor vendor,
      User createdBy,
      User? dispatchedBy,
      User? deliveredBy,
      DateTime? dispatchedAt,
      DateTime? deliveredAt,
      DateTime? cancelledAt,
      DateTime createdAt,
      DateTime updatedAt,
      List<String> allowedActions});

  $WasteRecordForTransportationCopyWith<$Res> get wasteRecord;
  $VendorCopyWith<$Res> get vendor;
  $UserCopyWith<$Res> get createdBy;
  $UserCopyWith<$Res>? get dispatchedBy;
  $UserCopyWith<$Res>? get deliveredBy;
}

/// @nodoc
class _$TransportationModelCopyWithImpl<$Res, $Val extends TransportationModel>
    implements $TransportationModelCopyWith<$Res> {
  _$TransportationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transportationNumber = null,
    Object? date = null,
    Object? status = null,
    Object? quantity = null,
    Object? unit = null,
    Object? wasteRecord = null,
    Object? vendor = null,
    Object? createdBy = null,
    Object? dispatchedBy = freezed,
    Object? deliveredBy = freezed,
    Object? dispatchedAt = freezed,
    Object? deliveredAt = freezed,
    Object? cancelledAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? allowedActions = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      transportationNumber: null == transportationNumber
          ? _value.transportationNumber
          : transportationNumber // ignore: cast_nullable_to_non_nullable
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
      wasteRecord: null == wasteRecord
          ? _value.wasteRecord
          : wasteRecord // ignore: cast_nullable_to_non_nullable
              as WasteRecordForTransportation,
      vendor: null == vendor
          ? _value.vendor
          : vendor // ignore: cast_nullable_to_non_nullable
              as Vendor,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as User,
      dispatchedBy: freezed == dispatchedBy
          ? _value.dispatchedBy
          : dispatchedBy // ignore: cast_nullable_to_non_nullable
              as User?,
      deliveredBy: freezed == deliveredBy
          ? _value.deliveredBy
          : deliveredBy // ignore: cast_nullable_to_non_nullable
              as User?,
      dispatchedAt: freezed == dispatchedAt
          ? _value.dispatchedAt
          : dispatchedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deliveredAt: freezed == deliveredAt
          ? _value.deliveredAt
          : deliveredAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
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
  $WasteRecordForTransportationCopyWith<$Res> get wasteRecord {
    return $WasteRecordForTransportationCopyWith<$Res>(_value.wasteRecord,
        (value) {
      return _then(_value.copyWith(wasteRecord: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $VendorCopyWith<$Res> get vendor {
    return $VendorCopyWith<$Res>(_value.vendor, (value) {
      return _then(_value.copyWith(vendor: value) as $Val);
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
  $UserCopyWith<$Res>? get dispatchedBy {
    if (_value.dispatchedBy == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.dispatchedBy!, (value) {
      return _then(_value.copyWith(dispatchedBy: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get deliveredBy {
    if (_value.deliveredBy == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.deliveredBy!, (value) {
      return _then(_value.copyWith(deliveredBy: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TransportationModelDataImplCopyWith<$Res>
    implements $TransportationModelCopyWith<$Res> {
  factory _$$TransportationModelDataImplCopyWith(
          _$TransportationModelDataImpl value,
          $Res Function(_$TransportationModelDataImpl) then) =
      __$$TransportationModelDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String transportationNumber,
      DateTime date,
      String status,
      double quantity,
      String unit,
      WasteRecordForTransportation wasteRecord,
      Vendor vendor,
      User createdBy,
      User? dispatchedBy,
      User? deliveredBy,
      DateTime? dispatchedAt,
      DateTime? deliveredAt,
      DateTime? cancelledAt,
      DateTime createdAt,
      DateTime updatedAt,
      List<String> allowedActions});

  @override
  $WasteRecordForTransportationCopyWith<$Res> get wasteRecord;
  @override
  $VendorCopyWith<$Res> get vendor;
  @override
  $UserCopyWith<$Res> get createdBy;
  @override
  $UserCopyWith<$Res>? get dispatchedBy;
  @override
  $UserCopyWith<$Res>? get deliveredBy;
}

/// @nodoc
class __$$TransportationModelDataImplCopyWithImpl<$Res>
    extends _$TransportationModelCopyWithImpl<$Res,
        _$TransportationModelDataImpl>
    implements _$$TransportationModelDataImplCopyWith<$Res> {
  __$$TransportationModelDataImplCopyWithImpl(
      _$TransportationModelDataImpl _value,
      $Res Function(_$TransportationModelDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transportationNumber = null,
    Object? date = null,
    Object? status = null,
    Object? quantity = null,
    Object? unit = null,
    Object? wasteRecord = null,
    Object? vendor = null,
    Object? createdBy = null,
    Object? dispatchedBy = freezed,
    Object? deliveredBy = freezed,
    Object? dispatchedAt = freezed,
    Object? deliveredAt = freezed,
    Object? cancelledAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? allowedActions = null,
  }) {
    return _then(_$TransportationModelDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      transportationNumber: null == transportationNumber
          ? _value.transportationNumber
          : transportationNumber // ignore: cast_nullable_to_non_nullable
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
      wasteRecord: null == wasteRecord
          ? _value.wasteRecord
          : wasteRecord // ignore: cast_nullable_to_non_nullable
              as WasteRecordForTransportation,
      vendor: null == vendor
          ? _value.vendor
          : vendor // ignore: cast_nullable_to_non_nullable
              as Vendor,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as User,
      dispatchedBy: freezed == dispatchedBy
          ? _value.dispatchedBy
          : dispatchedBy // ignore: cast_nullable_to_non_nullable
              as User?,
      deliveredBy: freezed == deliveredBy
          ? _value.deliveredBy
          : deliveredBy // ignore: cast_nullable_to_non_nullable
              as User?,
      dispatchedAt: freezed == dispatchedAt
          ? _value.dispatchedAt
          : dispatchedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deliveredAt: freezed == deliveredAt
          ? _value.deliveredAt
          : deliveredAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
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
class _$TransportationModelDataImpl implements TransportationModelData {
  const _$TransportationModelDataImpl(
      {required this.id,
      required this.transportationNumber,
      required this.date,
      required this.status,
      required this.quantity,
      required this.unit,
      required this.wasteRecord,
      required this.vendor,
      required this.createdBy,
      this.dispatchedBy,
      this.deliveredBy,
      this.dispatchedAt,
      this.deliveredAt,
      this.cancelledAt,
      required this.createdAt,
      required this.updatedAt,
      required final List<String> allowedActions})
      : _allowedActions = allowedActions;

  factory _$TransportationModelDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransportationModelDataImplFromJson(json);

  @override
  final String id;
  @override
  final String transportationNumber;
  @override
  final DateTime date;
  @override
  final String status;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final WasteRecordForTransportation wasteRecord;
  @override
  final Vendor vendor;
  @override
  final User createdBy;
  @override
  final User? dispatchedBy;
  @override
  final User? deliveredBy;
  @override
  final DateTime? dispatchedAt;
  @override
  final DateTime? deliveredAt;
  @override
  final DateTime? cancelledAt;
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
    return 'TransportationModel(id: $id, transportationNumber: $transportationNumber, date: $date, status: $status, quantity: $quantity, unit: $unit, wasteRecord: $wasteRecord, vendor: $vendor, createdBy: $createdBy, dispatchedBy: $dispatchedBy, deliveredBy: $deliveredBy, dispatchedAt: $dispatchedAt, deliveredAt: $deliveredAt, cancelledAt: $cancelledAt, createdAt: $createdAt, updatedAt: $updatedAt, allowedActions: $allowedActions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransportationModelDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transportationNumber, transportationNumber) ||
                other.transportationNumber == transportationNumber) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.wasteRecord, wasteRecord) ||
                other.wasteRecord == wasteRecord) &&
            (identical(other.vendor, vendor) || other.vendor == vendor) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.dispatchedBy, dispatchedBy) ||
                other.dispatchedBy == dispatchedBy) &&
            (identical(other.deliveredBy, deliveredBy) ||
                other.deliveredBy == deliveredBy) &&
            (identical(other.dispatchedAt, dispatchedAt) ||
                other.dispatchedAt == dispatchedAt) &&
            (identical(other.deliveredAt, deliveredAt) ||
                other.deliveredAt == deliveredAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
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
      transportationNumber,
      date,
      status,
      quantity,
      unit,
      wasteRecord,
      vendor,
      createdBy,
      dispatchedBy,
      deliveredBy,
      dispatchedAt,
      deliveredAt,
      cancelledAt,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_allowedActions));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransportationModelDataImplCopyWith<_$TransportationModelDataImpl>
      get copyWith => __$$TransportationModelDataImplCopyWithImpl<
          _$TransportationModelDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransportationModelDataImplToJson(
      this,
    );
  }
}

abstract class TransportationModelData implements TransportationModel {
  const factory TransportationModelData(
          {required final String id,
          required final String transportationNumber,
          required final DateTime date,
          required final String status,
          required final double quantity,
          required final String unit,
          required final WasteRecordForTransportation wasteRecord,
          required final Vendor vendor,
          required final User createdBy,
          final User? dispatchedBy,
          final User? deliveredBy,
          final DateTime? dispatchedAt,
          final DateTime? deliveredAt,
          final DateTime? cancelledAt,
          required final DateTime createdAt,
          required final DateTime updatedAt,
          required final List<String> allowedActions}) =
      _$TransportationModelDataImpl;

  factory TransportationModelData.fromJson(Map<String, dynamic> json) =
      _$TransportationModelDataImpl.fromJson;

  @override
  String get id;
  @override
  String get transportationNumber;
  @override
  DateTime get date;
  @override
  String get status;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  WasteRecordForTransportation get wasteRecord;
  @override
  Vendor get vendor;
  @override
  User get createdBy;
  @override
  User? get dispatchedBy;
  @override
  User? get deliveredBy;
  @override
  DateTime? get dispatchedAt;
  @override
  DateTime? get deliveredAt;
  @override
  DateTime? get cancelledAt;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  List<String> get allowedActions;
  @override
  @JsonKey(ignore: true)
  _$$TransportationModelDataImplCopyWith<_$TransportationModelDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

WasteRecordForTransportation _$WasteRecordForTransportationFromJson(
    Map<String, dynamic> json) {
  return WasteRecordForTransportationData.fromJson(json);
}

/// @nodoc
mixin _$WasteRecordForTransportation {
  String get id => throw _privateConstructorUsedError;
  String get recordNumber => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  WasteType get wasteType => throw _privateConstructorUsedError;
  double? get remainingQuantity => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WasteRecordForTransportationCopyWith<WasteRecordForTransportation>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WasteRecordForTransportationCopyWith<$Res> {
  factory $WasteRecordForTransportationCopyWith(
          WasteRecordForTransportation value,
          $Res Function(WasteRecordForTransportation) then) =
      _$WasteRecordForTransportationCopyWithImpl<$Res,
          WasteRecordForTransportation>;
  @useResult
  $Res call(
      {String id,
      String recordNumber,
      DateTime date,
      double quantity,
      String unit,
      String source,
      WasteType wasteType,
      double? remainingQuantity});

  $WasteTypeCopyWith<$Res> get wasteType;
}

/// @nodoc
class _$WasteRecordForTransportationCopyWithImpl<$Res,
        $Val extends WasteRecordForTransportation>
    implements $WasteRecordForTransportationCopyWith<$Res> {
  _$WasteRecordForTransportationCopyWithImpl(this._value, this._then);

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
    Object? quantity = null,
    Object? unit = null,
    Object? source = null,
    Object? wasteType = null,
    Object? remainingQuantity = freezed,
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
      wasteType: null == wasteType
          ? _value.wasteType
          : wasteType // ignore: cast_nullable_to_non_nullable
              as WasteType,
      remainingQuantity: freezed == remainingQuantity
          ? _value.remainingQuantity
          : remainingQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $WasteTypeCopyWith<$Res> get wasteType {
    return $WasteTypeCopyWith<$Res>(_value.wasteType, (value) {
      return _then(_value.copyWith(wasteType: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WasteRecordForTransportationDataImplCopyWith<$Res>
    implements $WasteRecordForTransportationCopyWith<$Res> {
  factory _$$WasteRecordForTransportationDataImplCopyWith(
          _$WasteRecordForTransportationDataImpl value,
          $Res Function(_$WasteRecordForTransportationDataImpl) then) =
      __$$WasteRecordForTransportationDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String recordNumber,
      DateTime date,
      double quantity,
      String unit,
      String source,
      WasteType wasteType,
      double? remainingQuantity});

  @override
  $WasteTypeCopyWith<$Res> get wasteType;
}

/// @nodoc
class __$$WasteRecordForTransportationDataImplCopyWithImpl<$Res>
    extends _$WasteRecordForTransportationCopyWithImpl<$Res,
        _$WasteRecordForTransportationDataImpl>
    implements _$$WasteRecordForTransportationDataImplCopyWith<$Res> {
  __$$WasteRecordForTransportationDataImplCopyWithImpl(
      _$WasteRecordForTransportationDataImpl _value,
      $Res Function(_$WasteRecordForTransportationDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? recordNumber = null,
    Object? date = null,
    Object? quantity = null,
    Object? unit = null,
    Object? source = null,
    Object? wasteType = null,
    Object? remainingQuantity = freezed,
  }) {
    return _then(_$WasteRecordForTransportationDataImpl(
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
      wasteType: null == wasteType
          ? _value.wasteType
          : wasteType // ignore: cast_nullable_to_non_nullable
              as WasteType,
      remainingQuantity: freezed == remainingQuantity
          ? _value.remainingQuantity
          : remainingQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WasteRecordForTransportationDataImpl
    implements WasteRecordForTransportationData {
  const _$WasteRecordForTransportationDataImpl(
      {required this.id,
      required this.recordNumber,
      required this.date,
      required this.quantity,
      required this.unit,
      required this.source,
      required this.wasteType,
      this.remainingQuantity});

  factory _$WasteRecordForTransportationDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$WasteRecordForTransportationDataImplFromJson(json);

  @override
  final String id;
  @override
  final String recordNumber;
  @override
  final DateTime date;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final String source;
  @override
  final WasteType wasteType;
  @override
  final double? remainingQuantity;

  @override
  String toString() {
    return 'WasteRecordForTransportation(id: $id, recordNumber: $recordNumber, date: $date, quantity: $quantity, unit: $unit, source: $source, wasteType: $wasteType, remainingQuantity: $remainingQuantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WasteRecordForTransportationDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.recordNumber, recordNumber) ||
                other.recordNumber == recordNumber) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.wasteType, wasteType) ||
                other.wasteType == wasteType) &&
            (identical(other.remainingQuantity, remainingQuantity) ||
                other.remainingQuantity == remainingQuantity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, recordNumber, date, quantity,
      unit, source, wasteType, remainingQuantity);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WasteRecordForTransportationDataImplCopyWith<
          _$WasteRecordForTransportationDataImpl>
      get copyWith => __$$WasteRecordForTransportationDataImplCopyWithImpl<
          _$WasteRecordForTransportationDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WasteRecordForTransportationDataImplToJson(
      this,
    );
  }
}

abstract class WasteRecordForTransportationData
    implements WasteRecordForTransportation {
  const factory WasteRecordForTransportationData(
          {required final String id,
          required final String recordNumber,
          required final DateTime date,
          required final double quantity,
          required final String unit,
          required final String source,
          required final WasteType wasteType,
          final double? remainingQuantity}) =
      _$WasteRecordForTransportationDataImpl;

  factory WasteRecordForTransportationData.fromJson(Map<String, dynamic> json) =
      _$WasteRecordForTransportationDataImpl.fromJson;

  @override
  String get id;
  @override
  String get recordNumber;
  @override
  DateTime get date;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  String get source;
  @override
  WasteType get wasteType;
  @override
  double? get remainingQuantity;
  @override
  @JsonKey(ignore: true)
  _$$WasteRecordForTransportationDataImplCopyWith<
          _$WasteRecordForTransportationDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CreateTransportationRequest _$CreateTransportationRequestFromJson(
    Map<String, dynamic> json) {
  return CreateTransportationRequestData.fromJson(json);
}

/// @nodoc
mixin _$CreateTransportationRequest {
  DateTime get date => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String get wasteRecordId => throw _privateConstructorUsedError;
  String get vendorId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateTransportationRequestCopyWith<CreateTransportationRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateTransportationRequestCopyWith<$Res> {
  factory $CreateTransportationRequestCopyWith(
          CreateTransportationRequest value,
          $Res Function(CreateTransportationRequest) then) =
      _$CreateTransportationRequestCopyWithImpl<$Res,
          CreateTransportationRequest>;
  @useResult
  $Res call(
      {DateTime date,
      double quantity,
      String unit,
      String wasteRecordId,
      String vendorId});
}

/// @nodoc
class _$CreateTransportationRequestCopyWithImpl<$Res,
        $Val extends CreateTransportationRequest>
    implements $CreateTransportationRequestCopyWith<$Res> {
  _$CreateTransportationRequestCopyWithImpl(this._value, this._then);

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
    Object? wasteRecordId = null,
    Object? vendorId = null,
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
      wasteRecordId: null == wasteRecordId
          ? _value.wasteRecordId
          : wasteRecordId // ignore: cast_nullable_to_non_nullable
              as String,
      vendorId: null == vendorId
          ? _value.vendorId
          : vendorId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateTransportationRequestDataImplCopyWith<$Res>
    implements $CreateTransportationRequestCopyWith<$Res> {
  factory _$$CreateTransportationRequestDataImplCopyWith(
          _$CreateTransportationRequestDataImpl value,
          $Res Function(_$CreateTransportationRequestDataImpl) then) =
      __$$CreateTransportationRequestDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime date,
      double quantity,
      String unit,
      String wasteRecordId,
      String vendorId});
}

/// @nodoc
class __$$CreateTransportationRequestDataImplCopyWithImpl<$Res>
    extends _$CreateTransportationRequestCopyWithImpl<$Res,
        _$CreateTransportationRequestDataImpl>
    implements _$$CreateTransportationRequestDataImplCopyWith<$Res> {
  __$$CreateTransportationRequestDataImplCopyWithImpl(
      _$CreateTransportationRequestDataImpl _value,
      $Res Function(_$CreateTransportationRequestDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? quantity = null,
    Object? unit = null,
    Object? wasteRecordId = null,
    Object? vendorId = null,
  }) {
    return _then(_$CreateTransportationRequestDataImpl(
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
      wasteRecordId: null == wasteRecordId
          ? _value.wasteRecordId
          : wasteRecordId // ignore: cast_nullable_to_non_nullable
              as String,
      vendorId: null == vendorId
          ? _value.vendorId
          : vendorId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateTransportationRequestDataImpl
    implements CreateTransportationRequestData {
  const _$CreateTransportationRequestDataImpl(
      {required this.date,
      required this.quantity,
      required this.unit,
      required this.wasteRecordId,
      required this.vendorId});

  factory _$CreateTransportationRequestDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CreateTransportationRequestDataImplFromJson(json);

  @override
  final DateTime date;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final String wasteRecordId;
  @override
  final String vendorId;

  @override
  String toString() {
    return 'CreateTransportationRequest(date: $date, quantity: $quantity, unit: $unit, wasteRecordId: $wasteRecordId, vendorId: $vendorId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateTransportationRequestDataImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.wasteRecordId, wasteRecordId) ||
                other.wasteRecordId == wasteRecordId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, date, quantity, unit, wasteRecordId, vendorId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateTransportationRequestDataImplCopyWith<
          _$CreateTransportationRequestDataImpl>
      get copyWith => __$$CreateTransportationRequestDataImplCopyWithImpl<
          _$CreateTransportationRequestDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateTransportationRequestDataImplToJson(
      this,
    );
  }
}

abstract class CreateTransportationRequestData
    implements CreateTransportationRequest {
  const factory CreateTransportationRequestData(
      {required final DateTime date,
      required final double quantity,
      required final String unit,
      required final String wasteRecordId,
      required final String vendorId}) = _$CreateTransportationRequestDataImpl;

  factory CreateTransportationRequestData.fromJson(Map<String, dynamic> json) =
      _$CreateTransportationRequestDataImpl.fromJson;

  @override
  DateTime get date;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  String get wasteRecordId;
  @override
  String get vendorId;
  @override
  @JsonKey(ignore: true)
  _$$CreateTransportationRequestDataImplCopyWith<
          _$CreateTransportationRequestDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UpdateTransportationRequest _$UpdateTransportationRequestFromJson(
    Map<String, dynamic> json) {
  return UpdateTransportationRequestData.fromJson(json);
}

/// @nodoc
mixin _$UpdateTransportationRequest {
  DateTime? get date => throw _privateConstructorUsedError;
  double? get quantity => throw _privateConstructorUsedError;
  String? get unit => throw _privateConstructorUsedError;
  String? get wasteRecordId => throw _privateConstructorUsedError;
  String? get vendorId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateTransportationRequestCopyWith<UpdateTransportationRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateTransportationRequestCopyWith<$Res> {
  factory $UpdateTransportationRequestCopyWith(
          UpdateTransportationRequest value,
          $Res Function(UpdateTransportationRequest) then) =
      _$UpdateTransportationRequestCopyWithImpl<$Res,
          UpdateTransportationRequest>;
  @useResult
  $Res call(
      {DateTime? date,
      double? quantity,
      String? unit,
      String? wasteRecordId,
      String? vendorId});
}

/// @nodoc
class _$UpdateTransportationRequestCopyWithImpl<$Res,
        $Val extends UpdateTransportationRequest>
    implements $UpdateTransportationRequestCopyWith<$Res> {
  _$UpdateTransportationRequestCopyWithImpl(this._value, this._then);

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
    Object? wasteRecordId = freezed,
    Object? vendorId = freezed,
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
      wasteRecordId: freezed == wasteRecordId
          ? _value.wasteRecordId
          : wasteRecordId // ignore: cast_nullable_to_non_nullable
              as String?,
      vendorId: freezed == vendorId
          ? _value.vendorId
          : vendorId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateTransportationRequestDataImplCopyWith<$Res>
    implements $UpdateTransportationRequestCopyWith<$Res> {
  factory _$$UpdateTransportationRequestDataImplCopyWith(
          _$UpdateTransportationRequestDataImpl value,
          $Res Function(_$UpdateTransportationRequestDataImpl) then) =
      __$$UpdateTransportationRequestDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime? date,
      double? quantity,
      String? unit,
      String? wasteRecordId,
      String? vendorId});
}

/// @nodoc
class __$$UpdateTransportationRequestDataImplCopyWithImpl<$Res>
    extends _$UpdateTransportationRequestCopyWithImpl<$Res,
        _$UpdateTransportationRequestDataImpl>
    implements _$$UpdateTransportationRequestDataImplCopyWith<$Res> {
  __$$UpdateTransportationRequestDataImplCopyWithImpl(
      _$UpdateTransportationRequestDataImpl _value,
      $Res Function(_$UpdateTransportationRequestDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? quantity = freezed,
    Object? unit = freezed,
    Object? wasteRecordId = freezed,
    Object? vendorId = freezed,
  }) {
    return _then(_$UpdateTransportationRequestDataImpl(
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
      wasteRecordId: freezed == wasteRecordId
          ? _value.wasteRecordId
          : wasteRecordId // ignore: cast_nullable_to_non_nullable
              as String?,
      vendorId: freezed == vendorId
          ? _value.vendorId
          : vendorId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateTransportationRequestDataImpl
    implements UpdateTransportationRequestData {
  const _$UpdateTransportationRequestDataImpl(
      {this.date, this.quantity, this.unit, this.wasteRecordId, this.vendorId});

  factory _$UpdateTransportationRequestDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UpdateTransportationRequestDataImplFromJson(json);

  @override
  final DateTime? date;
  @override
  final double? quantity;
  @override
  final String? unit;
  @override
  final String? wasteRecordId;
  @override
  final String? vendorId;

  @override
  String toString() {
    return 'UpdateTransportationRequest(date: $date, quantity: $quantity, unit: $unit, wasteRecordId: $wasteRecordId, vendorId: $vendorId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateTransportationRequestDataImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.wasteRecordId, wasteRecordId) ||
                other.wasteRecordId == wasteRecordId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, date, quantity, unit, wasteRecordId, vendorId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateTransportationRequestDataImplCopyWith<
          _$UpdateTransportationRequestDataImpl>
      get copyWith => __$$UpdateTransportationRequestDataImplCopyWithImpl<
          _$UpdateTransportationRequestDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateTransportationRequestDataImplToJson(
      this,
    );
  }
}

abstract class UpdateTransportationRequestData
    implements UpdateTransportationRequest {
  const factory UpdateTransportationRequestData(
      {final DateTime? date,
      final double? quantity,
      final String? unit,
      final String? wasteRecordId,
      final String? vendorId}) = _$UpdateTransportationRequestDataImpl;

  factory UpdateTransportationRequestData.fromJson(Map<String, dynamic> json) =
      _$UpdateTransportationRequestDataImpl.fromJson;

  @override
  DateTime? get date;
  @override
  double? get quantity;
  @override
  String? get unit;
  @override
  String? get wasteRecordId;
  @override
  String? get vendorId;
  @override
  @JsonKey(ignore: true)
  _$$UpdateTransportationRequestDataImplCopyWith<
          _$UpdateTransportationRequestDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TransportationOptionsResponse _$TransportationOptionsResponseFromJson(
    Map<String, dynamic> json) {
  return TransportationOptionsResponseData.fromJson(json);
}

/// @nodoc
mixin _$TransportationOptionsResponse {
  List<WasteRecordForTransportation> get wasteRecords =>
      throw _privateConstructorUsedError;
  List<Vendor> get vendors => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransportationOptionsResponseCopyWith<TransportationOptionsResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransportationOptionsResponseCopyWith<$Res> {
  factory $TransportationOptionsResponseCopyWith(
          TransportationOptionsResponse value,
          $Res Function(TransportationOptionsResponse) then) =
      _$TransportationOptionsResponseCopyWithImpl<$Res,
          TransportationOptionsResponse>;
  @useResult
  $Res call(
      {List<WasteRecordForTransportation> wasteRecords, List<Vendor> vendors});
}

/// @nodoc
class _$TransportationOptionsResponseCopyWithImpl<$Res,
        $Val extends TransportationOptionsResponse>
    implements $TransportationOptionsResponseCopyWith<$Res> {
  _$TransportationOptionsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wasteRecords = null,
    Object? vendors = null,
  }) {
    return _then(_value.copyWith(
      wasteRecords: null == wasteRecords
          ? _value.wasteRecords
          : wasteRecords // ignore: cast_nullable_to_non_nullable
              as List<WasteRecordForTransportation>,
      vendors: null == vendors
          ? _value.vendors
          : vendors // ignore: cast_nullable_to_non_nullable
              as List<Vendor>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransportationOptionsResponseDataImplCopyWith<$Res>
    implements $TransportationOptionsResponseCopyWith<$Res> {
  factory _$$TransportationOptionsResponseDataImplCopyWith(
          _$TransportationOptionsResponseDataImpl value,
          $Res Function(_$TransportationOptionsResponseDataImpl) then) =
      __$$TransportationOptionsResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<WasteRecordForTransportation> wasteRecords, List<Vendor> vendors});
}

/// @nodoc
class __$$TransportationOptionsResponseDataImplCopyWithImpl<$Res>
    extends _$TransportationOptionsResponseCopyWithImpl<$Res,
        _$TransportationOptionsResponseDataImpl>
    implements _$$TransportationOptionsResponseDataImplCopyWith<$Res> {
  __$$TransportationOptionsResponseDataImplCopyWithImpl(
      _$TransportationOptionsResponseDataImpl _value,
      $Res Function(_$TransportationOptionsResponseDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wasteRecords = null,
    Object? vendors = null,
  }) {
    return _then(_$TransportationOptionsResponseDataImpl(
      wasteRecords: null == wasteRecords
          ? _value._wasteRecords
          : wasteRecords // ignore: cast_nullable_to_non_nullable
              as List<WasteRecordForTransportation>,
      vendors: null == vendors
          ? _value._vendors
          : vendors // ignore: cast_nullable_to_non_nullable
              as List<Vendor>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransportationOptionsResponseDataImpl
    implements TransportationOptionsResponseData {
  const _$TransportationOptionsResponseDataImpl(
      {required final List<WasteRecordForTransportation> wasteRecords,
      required final List<Vendor> vendors})
      : _wasteRecords = wasteRecords,
        _vendors = vendors;

  factory _$TransportationOptionsResponseDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$TransportationOptionsResponseDataImplFromJson(json);

  final List<WasteRecordForTransportation> _wasteRecords;
  @override
  List<WasteRecordForTransportation> get wasteRecords {
    if (_wasteRecords is EqualUnmodifiableListView) return _wasteRecords;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_wasteRecords);
  }

  final List<Vendor> _vendors;
  @override
  List<Vendor> get vendors {
    if (_vendors is EqualUnmodifiableListView) return _vendors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vendors);
  }

  @override
  String toString() {
    return 'TransportationOptionsResponse(wasteRecords: $wasteRecords, vendors: $vendors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransportationOptionsResponseDataImpl &&
            const DeepCollectionEquality()
                .equals(other._wasteRecords, _wasteRecords) &&
            const DeepCollectionEquality().equals(other._vendors, _vendors));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_wasteRecords),
      const DeepCollectionEquality().hash(_vendors));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransportationOptionsResponseDataImplCopyWith<
          _$TransportationOptionsResponseDataImpl>
      get copyWith => __$$TransportationOptionsResponseDataImplCopyWithImpl<
          _$TransportationOptionsResponseDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransportationOptionsResponseDataImplToJson(
      this,
    );
  }
}

abstract class TransportationOptionsResponseData
    implements TransportationOptionsResponse {
  const factory TransportationOptionsResponseData(
          {required final List<WasteRecordForTransportation> wasteRecords,
          required final List<Vendor> vendors}) =
      _$TransportationOptionsResponseDataImpl;

  factory TransportationOptionsResponseData.fromJson(
          Map<String, dynamic> json) =
      _$TransportationOptionsResponseDataImpl.fromJson;

  @override
  List<WasteRecordForTransportation> get wasteRecords;
  @override
  List<Vendor> get vendors;
  @override
  @JsonKey(ignore: true)
  _$$TransportationOptionsResponseDataImplCopyWith<
          _$TransportationOptionsResponseDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TransportationQueryParams _$TransportationQueryParamsFromJson(
    Map<String, dynamic> json) {
  return TransportationQueryParamsData.fromJson(json);
}

/// @nodoc
mixin _$TransportationQueryParams {
  String? get status => throw _privateConstructorUsedError;
  String? get search => throw _privateConstructorUsedError;
  int get perPage => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransportationQueryParamsCopyWith<TransportationQueryParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransportationQueryParamsCopyWith<$Res> {
  factory $TransportationQueryParamsCopyWith(TransportationQueryParams value,
          $Res Function(TransportationQueryParams) then) =
      _$TransportationQueryParamsCopyWithImpl<$Res, TransportationQueryParams>;
  @useResult
  $Res call({String? status, String? search, int perPage, int? page});
}

/// @nodoc
class _$TransportationQueryParamsCopyWithImpl<$Res,
        $Val extends TransportationQueryParams>
    implements $TransportationQueryParamsCopyWith<$Res> {
  _$TransportationQueryParamsCopyWithImpl(this._value, this._then);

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
abstract class _$$TransportationQueryParamsDataImplCopyWith<$Res>
    implements $TransportationQueryParamsCopyWith<$Res> {
  factory _$$TransportationQueryParamsDataImplCopyWith(
          _$TransportationQueryParamsDataImpl value,
          $Res Function(_$TransportationQueryParamsDataImpl) then) =
      __$$TransportationQueryParamsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? status, String? search, int perPage, int? page});
}

/// @nodoc
class __$$TransportationQueryParamsDataImplCopyWithImpl<$Res>
    extends _$TransportationQueryParamsCopyWithImpl<$Res,
        _$TransportationQueryParamsDataImpl>
    implements _$$TransportationQueryParamsDataImplCopyWith<$Res> {
  __$$TransportationQueryParamsDataImplCopyWithImpl(
      _$TransportationQueryParamsDataImpl _value,
      $Res Function(_$TransportationQueryParamsDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? search = freezed,
    Object? perPage = null,
    Object? page = freezed,
  }) {
    return _then(_$TransportationQueryParamsDataImpl(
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
class _$TransportationQueryParamsDataImpl
    implements TransportationQueryParamsData {
  const _$TransportationQueryParamsDataImpl(
      {this.status, this.search, this.perPage = 15, this.page});

  factory _$TransportationQueryParamsDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$TransportationQueryParamsDataImplFromJson(json);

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
    return 'TransportationQueryParams(status: $status, search: $search, perPage: $perPage, page: $page)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransportationQueryParamsDataImpl &&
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
  _$$TransportationQueryParamsDataImplCopyWith<
          _$TransportationQueryParamsDataImpl>
      get copyWith => __$$TransportationQueryParamsDataImplCopyWithImpl<
          _$TransportationQueryParamsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransportationQueryParamsDataImplToJson(
      this,
    );
  }
}

abstract class TransportationQueryParamsData
    implements TransportationQueryParams {
  const factory TransportationQueryParamsData(
      {final String? status,
      final String? search,
      final int perPage,
      final int? page}) = _$TransportationQueryParamsDataImpl;

  factory TransportationQueryParamsData.fromJson(Map<String, dynamic> json) =
      _$TransportationQueryParamsDataImpl.fromJson;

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
  _$$TransportationQueryParamsDataImplCopyWith<
          _$TransportationQueryParamsDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TransportationListResponse _$TransportationListResponseFromJson(
  Map<String, dynamic> json,
) {
  return TransportationListResponseData.fromJson(
    json,
  );
}

/// @nodoc
mixin _$TransportationListResponse {
  List<TransportationModel> get data => throw _privateConstructorUsedError;
  PaginationMeta get meta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransportationListResponseCopyWith<TransportationListResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransportationListResponseCopyWith<$Res> {
  factory $TransportationListResponseCopyWith(TransportationListResponse value,
          $Res Function(TransportationListResponse) then) =
      _$TransportationListResponseCopyWithImpl<$Res,
          TransportationListResponse>;
  @useResult
  $Res call({List<TransportationModel> data, PaginationMeta meta});

  $PaginationMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$TransportationListResponseCopyWithImpl<$Res,
        $Val extends TransportationListResponse>
    implements $TransportationListResponseCopyWith<$Res> {
  _$TransportationListResponseCopyWithImpl(this._value, this._then);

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
              as List<TransportationModel>,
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
abstract class _$$TransportationListResponseDataImplCopyWith<$Res>
    implements $TransportationListResponseCopyWith<$Res> {
  factory _$$TransportationListResponseDataImplCopyWith(
          _$TransportationListResponseDataImpl value,
          $Res Function(_$TransportationListResponseDataImpl) then) =
      __$$TransportationListResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TransportationModel> data, PaginationMeta meta});

  @override
  $PaginationMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$$TransportationListResponseDataImplCopyWithImpl<$Res>
    extends _$TransportationListResponseCopyWithImpl<$Res,
        _$TransportationListResponseDataImpl>
    implements _$$TransportationListResponseDataImplCopyWith<$Res> {
  __$$TransportationListResponseDataImplCopyWithImpl(
      _$TransportationListResponseDataImpl _value,
      $Res Function(_$TransportationListResponseDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_$TransportationListResponseDataImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TransportationModel>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as PaginationMeta,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransportationListResponseDataImpl
    implements TransportationListResponseData {
  const _$TransportationListResponseDataImpl(
      {required final List<TransportationModel> data, required this.meta})
      : _data = data;

  factory _$TransportationListResponseDataImpl.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$$TransportationListResponseDataImplFromJson(
        json,
      );

  final List<TransportationModel> _data;
  @override
  List<TransportationModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final PaginationMeta meta;

  @override
  String toString() {
    return 'TransportationListResponse(data: $data, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransportationListResponseDataImpl &&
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
  _$$TransportationListResponseDataImplCopyWith<
          _$TransportationListResponseDataImpl>
      get copyWith => __$$TransportationListResponseDataImplCopyWithImpl<
          _$TransportationListResponseDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransportationListResponseDataImplToJson(
      this,
    );
  }
}

abstract class TransportationListResponseData
    implements TransportationListResponse {
  const factory TransportationListResponseData(
          {required final List<TransportationModel> data,
          required final PaginationMeta meta}) =
      _$TransportationListResponseDataImpl;

  factory TransportationListResponseData.fromJson(
    Map<String, dynamic> json,
  ) = _$TransportationListResponseDataImpl.fromJson;

  @override
  List<TransportationModel> get data;
  @override
  PaginationMeta get meta;
  @override
  @JsonKey(ignore: true)
  _$$TransportationListResponseDataImplCopyWith<
          _$TransportationListResponseDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
