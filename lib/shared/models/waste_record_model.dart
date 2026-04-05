import 'package:freezed_annotation/freezed_annotation.dart';
import 'auth_model.dart';
import 'api_response.dart';

part 'waste_record_model.freezed.dart';
part 'waste_record_model.g.dart';

/// Waste Record Model (API Response)
@freezed
class WasteRecordModel with _$WasteRecordModel {
  const factory WasteRecordModel({
    required String id,
    required String recordNumber,
    required DateTime date,
    required String status,
    required double quantity,
    required String unit,
    required String source,
    String? description,
    String? notes,
    required WasteType wasteType,
    required User createdBy,
    User? submittedBy,
    User? approvedBy,
    DateTime? submittedAt,
    DateTime? approvedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    required List<String> allowedActions,
  }) = WasteRecordModelData;

  factory WasteRecordModel.fromJson(Map<String, dynamic> json) =>
      _$WasteRecordModelFromJson(json);
}

/// Create Waste Record Request
@freezed
class CreateWasteRecordRequest with _$CreateWasteRecordRequest {
  const factory CreateWasteRecordRequest({
    required DateTime date,
    required double quantity,
    required String unit,
    required String source,
    String? description,
    String? notes,
    required String wasteTypeId,
  }) = CreateWasteRecordRequestData;

  factory CreateWasteRecordRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateWasteRecordRequestFromJson(json);
}

/// Update Waste Record Request
@freezed
class UpdateWasteRecordRequest with _$UpdateWasteRecordRequest {
  const factory UpdateWasteRecordRequest({
    DateTime? date,
    double? quantity,
    String? unit,
    String? source,
    String? description,
    String? notes,
    String? wasteTypeId,
  }) = UpdateWasteRecordRequestData;

  factory UpdateWasteRecordRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateWasteRecordRequestFromJson(json);
}

/// Waste Record List Query Params
@freezed
class WasteRecordQueryParams with _$WasteRecordQueryParams {
  const factory WasteRecordQueryParams({
    String? status,
    String? search,
    @Default(15) int perPage,
    int? page,
  }) = WasteRecordQueryParamsData;

  factory WasteRecordQueryParams.fromJson(Map<String, dynamic> json) =>
      _$WasteRecordQueryParamsFromJson(json);
}

/// Waste Record List Response
@Freezed(genericArgumentFactories: true)
class WasteRecordListResponse with _$WasteRecordListResponse {
  const factory WasteRecordListResponse({
    required List<WasteRecordModel> data,
    required PaginationMeta meta,
  }) = WasteRecordListResponseData;

  factory WasteRecordListResponse.fromJson(Map<String, dynamic> json) =>
      _$WasteRecordListResponseFromJson(json);
}
