// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transportation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransportationModelDataImpl _$$TransportationModelDataImplFromJson(
        Map<String, dynamic> json) =>
    _$TransportationModelDataImpl(
      id: json['id'] as String,
      transportationNumber: json['transportationNumber'] as String,
      date: DateTime.parse(json['date'] as String),
      status: json['status'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      wasteRecord: WasteRecordForTransportation.fromJson(
          json['wasteRecord'] as Map<String, dynamic>),
      vendor: Vendor.fromJson(json['vendor'] as Map<String, dynamic>),
      createdBy: User.fromJson(json['createdBy'] as Map<String, dynamic>),
      dispatchedBy: json['dispatchedBy'] == null
          ? null
          : User.fromJson(json['dispatchedBy'] as Map<String, dynamic>),
      deliveredBy: json['deliveredBy'] == null
          ? null
          : User.fromJson(json['deliveredBy'] as Map<String, dynamic>),
      dispatchedAt: json['dispatchedAt'] == null
          ? null
          : DateTime.parse(json['dispatchedAt'] as String),
      deliveredAt: json['deliveredAt'] == null
          ? null
          : DateTime.parse(json['deliveredAt'] as String),
      cancelledAt: json['cancelledAt'] == null
          ? null
          : DateTime.parse(json['cancelledAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      allowedActions: (json['allowedActions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$TransportationModelDataImplToJson(
        _$TransportationModelDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'transportationNumber': instance.transportationNumber,
      'date': instance.date.toIso8601String(),
      'status': instance.status,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'wasteRecord': instance.wasteRecord,
      'vendor': instance.vendor,
      'createdBy': instance.createdBy,
      'dispatchedBy': instance.dispatchedBy,
      'deliveredBy': instance.deliveredBy,
      'dispatchedAt': instance.dispatchedAt?.toIso8601String(),
      'deliveredAt': instance.deliveredAt?.toIso8601String(),
      'cancelledAt': instance.cancelledAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'allowedActions': instance.allowedActions,
    };

_$WasteRecordForTransportationDataImpl
    _$$WasteRecordForTransportationDataImplFromJson(
            Map<String, dynamic> json) =>
        _$WasteRecordForTransportationDataImpl(
          id: json['id'] as String,
          recordNumber: json['recordNumber'] as String,
          date: DateTime.parse(json['date'] as String),
          quantity: (json['quantity'] as num).toDouble(),
          unit: json['unit'] as String,
          source: json['source'] as String,
          wasteType:
              WasteType.fromJson(json['wasteType'] as Map<String, dynamic>),
          remainingQuantity: (json['remainingQuantity'] as num?)?.toDouble(),
        );

Map<String, dynamic> _$$WasteRecordForTransportationDataImplToJson(
        _$WasteRecordForTransportationDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'recordNumber': instance.recordNumber,
      'date': instance.date.toIso8601String(),
      'quantity': instance.quantity,
      'unit': instance.unit,
      'source': instance.source,
      'wasteType': instance.wasteType,
      'remainingQuantity': instance.remainingQuantity,
    };

_$CreateTransportationRequestDataImpl
    _$$CreateTransportationRequestDataImplFromJson(Map<String, dynamic> json) =>
        _$CreateTransportationRequestDataImpl(
          date: DateTime.parse(json['date'] as String),
          quantity: (json['quantity'] as num).toDouble(),
          unit: json['unit'] as String,
          wasteRecordId: json['wasteRecordId'] as String,
          vendorId: json['vendorId'] as String,
        );

Map<String, dynamic> _$$CreateTransportationRequestDataImplToJson(
        _$CreateTransportationRequestDataImpl instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'quantity': instance.quantity,
      'unit': instance.unit,
      'wasteRecordId': instance.wasteRecordId,
      'vendorId': instance.vendorId,
    };

_$UpdateTransportationRequestDataImpl
    _$$UpdateTransportationRequestDataImplFromJson(Map<String, dynamic> json) =>
        _$UpdateTransportationRequestDataImpl(
          date: json['date'] == null
              ? null
              : DateTime.parse(json['date'] as String),
          quantity: (json['quantity'] as num?)?.toDouble(),
          unit: json['unit'] as String?,
          wasteRecordId: json['wasteRecordId'] as String?,
          vendorId: json['vendorId'] as String?,
        );

Map<String, dynamic> _$$UpdateTransportationRequestDataImplToJson(
        _$UpdateTransportationRequestDataImpl instance) =>
    <String, dynamic>{
      'date': instance.date?.toIso8601String(),
      'quantity': instance.quantity,
      'unit': instance.unit,
      'wasteRecordId': instance.wasteRecordId,
      'vendorId': instance.vendorId,
    };

_$TransportationOptionsResponseDataImpl
    _$$TransportationOptionsResponseDataImplFromJson(
            Map<String, dynamic> json) =>
        _$TransportationOptionsResponseDataImpl(
          wasteRecords: (json['wasteRecords'] as List<dynamic>)
              .map((e) => WasteRecordForTransportation.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
          vendors: (json['vendors'] as List<dynamic>)
              .map((e) => Vendor.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$TransportationOptionsResponseDataImplToJson(
        _$TransportationOptionsResponseDataImpl instance) =>
    <String, dynamic>{
      'wasteRecords': instance.wasteRecords,
      'vendors': instance.vendors,
    };

_$TransportationQueryParamsDataImpl
    _$$TransportationQueryParamsDataImplFromJson(Map<String, dynamic> json) =>
        _$TransportationQueryParamsDataImpl(
          status: json['status'] as String?,
          search: json['search'] as String?,
          perPage: (json['perPage'] as num?)?.toInt() ?? 15,
          page: (json['page'] as num?)?.toInt(),
        );

Map<String, dynamic> _$$TransportationQueryParamsDataImplToJson(
        _$TransportationQueryParamsDataImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'search': instance.search,
      'perPage': instance.perPage,
      'page': instance.page,
    };

_$TransportationListResponseDataImpl
    _$$TransportationListResponseDataImplFromJson(Map<String, dynamic> json) =>
        _$TransportationListResponseDataImpl(
          data: (json['data'] as List<dynamic>)
              .map((e) =>
                  TransportationModel.fromJson(e as Map<String, dynamic>))
              .toList(),
          meta: PaginationMeta.fromJson(json['meta'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$TransportationListResponseDataImplToJson(
        _$TransportationListResponseDataImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'meta': instance.meta,
    };
