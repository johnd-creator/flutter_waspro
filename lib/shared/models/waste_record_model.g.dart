// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waste_record_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WasteRecordModelDataImpl _$$WasteRecordModelDataImplFromJson(
        Map<String, dynamic> json) =>
    _$WasteRecordModelDataImpl(
      id: json['id'] as String,
      recordNumber: json['recordNumber'] as String,
      date: DateTime.parse(json['date'] as String),
      status: json['status'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      source: json['source'] as String,
      description: json['description'] as String?,
      notes: json['notes'] as String?,
      wasteType: WasteType.fromJson(json['wasteType'] as Map<String, dynamic>),
      createdBy: User.fromJson(json['createdBy'] as Map<String, dynamic>),
      submittedBy: json['submittedBy'] == null
          ? null
          : User.fromJson(json['submittedBy'] as Map<String, dynamic>),
      approvedBy: json['approvedBy'] == null
          ? null
          : User.fromJson(json['approvedBy'] as Map<String, dynamic>),
      submittedAt: json['submittedAt'] == null
          ? null
          : DateTime.parse(json['submittedAt'] as String),
      approvedAt: json['approvedAt'] == null
          ? null
          : DateTime.parse(json['approvedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      allowedActions: (json['allowedActions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$WasteRecordModelDataImplToJson(
        _$WasteRecordModelDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'recordNumber': instance.recordNumber,
      'date': instance.date.toIso8601String(),
      'status': instance.status,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'source': instance.source,
      'description': instance.description,
      'notes': instance.notes,
      'wasteType': instance.wasteType,
      'createdBy': instance.createdBy,
      'submittedBy': instance.submittedBy,
      'approvedBy': instance.approvedBy,
      'submittedAt': instance.submittedAt?.toIso8601String(),
      'approvedAt': instance.approvedAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'allowedActions': instance.allowedActions,
    };

_$CreateWasteRecordRequestDataImpl _$$CreateWasteRecordRequestDataImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateWasteRecordRequestDataImpl(
      date: DateTime.parse(json['date'] as String),
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      source: json['source'] as String,
      description: json['description'] as String?,
      notes: json['notes'] as String?,
      wasteTypeId: json['wasteTypeId'] as String,
    );

Map<String, dynamic> _$$CreateWasteRecordRequestDataImplToJson(
        _$CreateWasteRecordRequestDataImpl instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'quantity': instance.quantity,
      'unit': instance.unit,
      'source': instance.source,
      'description': instance.description,
      'notes': instance.notes,
      'wasteTypeId': instance.wasteTypeId,
    };

_$UpdateWasteRecordRequestDataImpl _$$UpdateWasteRecordRequestDataImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateWasteRecordRequestDataImpl(
      date:
          json['date'] == null ? null : DateTime.parse(json['date'] as String),
      quantity: (json['quantity'] as num?)?.toDouble(),
      unit: json['unit'] as String?,
      source: json['source'] as String?,
      description: json['description'] as String?,
      notes: json['notes'] as String?,
      wasteTypeId: json['wasteTypeId'] as String?,
    );

Map<String, dynamic> _$$UpdateWasteRecordRequestDataImplToJson(
        _$UpdateWasteRecordRequestDataImpl instance) =>
    <String, dynamic>{
      'date': instance.date?.toIso8601String(),
      'quantity': instance.quantity,
      'unit': instance.unit,
      'source': instance.source,
      'description': instance.description,
      'notes': instance.notes,
      'wasteTypeId': instance.wasteTypeId,
    };

_$WasteRecordQueryParamsDataImpl _$$WasteRecordQueryParamsDataImplFromJson(
        Map<String, dynamic> json) =>
    _$WasteRecordQueryParamsDataImpl(
      status: json['status'] as String?,
      search: json['search'] as String?,
      perPage: (json['perPage'] as num?)?.toInt() ?? 15,
      page: (json['page'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$WasteRecordQueryParamsDataImplToJson(
        _$WasteRecordQueryParamsDataImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'search': instance.search,
      'perPage': instance.perPage,
      'page': instance.page,
    };

_$WasteRecordListResponseDataImpl _$$WasteRecordListResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$WasteRecordListResponseDataImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => WasteRecordModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: PaginationMeta.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$WasteRecordListResponseDataImplToJson(
        _$WasteRecordListResponseDataImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'meta': instance.meta,
    };
