import 'package:freezed_annotation/freezed_annotation.dart';
import 'auth_model.dart';
import 'api_response.dart';

part 'transportation_model.freezed.dart';
part 'transportation_model.g.dart';

/// Transportation Model (API Response)
@freezed
class TransportationModel with _$TransportationModel {
  const factory TransportationModel({
    required String id,
    required String transportationNumber,
    required DateTime date,
    required String status,
    required double quantity,
    required String unit,
    required WasteRecordForTransportation wasteRecord,
    required Vendor vendor,
    required User createdBy,
    User? dispatchedBy,
    User? deliveredBy,
    DateTime? dispatchedAt,
    DateTime? deliveredAt,
    DateTime? cancelledAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    required List<String> allowedActions,
  }) = TransportationModelData;

  factory TransportationModel.fromJson(Map<String, dynamic> json) =>
      _$TransportationModelFromJson(json);
}

/// Waste Record for Transportation (simplified)
@freezed
class WasteRecordForTransportation with _$WasteRecordForTransportation {
  const factory WasteRecordForTransportation({
    required String id,
    required String recordNumber,
    required DateTime date,
    required double quantity,
    required String unit,
    required String source,
    required WasteType wasteType,
    double? remainingQuantity,
  }) = WasteRecordForTransportationData;

  factory WasteRecordForTransportation.fromJson(Map<String, dynamic> json) =>
      _$WasteRecordForTransportationFromJson(json);
}

/// Create Transportation Request
@freezed
class CreateTransportationRequest with _$CreateTransportationRequest {
  const factory CreateTransportationRequest({
    required DateTime date,
    required double quantity,
    required String unit,
    required String wasteRecordId,
    required String vendorId,
  }) = CreateTransportationRequestData;

  factory CreateTransportationRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateTransportationRequestFromJson(json);
}

/// Update Transportation Request
@freezed
class UpdateTransportationRequest with _$UpdateTransportationRequest {
  const factory UpdateTransportationRequest({
    DateTime? date,
    double? quantity,
    String? unit,
    String? wasteRecordId,
    String? vendorId,
  }) = UpdateTransportationRequestData;

  factory UpdateTransportationRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateTransportationRequestFromJson(json);
}

/// Transportation Options Response (for create form)
@freezed
class TransportationOptionsResponse with _$TransportationOptionsResponse {
  const factory TransportationOptionsResponse({
    required List<WasteRecordForTransportation> wasteRecords,
    required List<Vendor> vendors,
  }) = TransportationOptionsResponseData;

  factory TransportationOptionsResponse.fromJson(Map<String, dynamic> json) =>
      _$TransportationOptionsResponseFromJson(json);
}

/// Transportation List Query Params
@freezed
class TransportationQueryParams with _$TransportationQueryParams {
  const factory TransportationQueryParams({
    String? status,
    String? search,
    @Default(15) int perPage,
    int? page,
  }) = TransportationQueryParamsData;

  factory TransportationQueryParams.fromJson(Map<String, dynamic> json) =>
      _$TransportationQueryParamsFromJson(json);
}

/// Transportation List Response
@Freezed(genericArgumentFactories: true)
class TransportationListResponse with _$TransportationListResponse {
  const factory TransportationListResponse({
    required List<TransportationModel> data,
    required PaginationMeta meta,
  }) = TransportationListResponseData;

  factory TransportationListResponse.fromJson(Map<String, dynamic> json) =>
      _$TransportationListResponseFromJson(json);
}
