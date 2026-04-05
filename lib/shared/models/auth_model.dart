// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_model.freezed.dart';
part 'auth_model.g.dart';

/// Login Request
@freezed
class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    required String email,
    required String password,
    @Default('flutter-mobile') String deviceName,
  }) = LoginRequestData;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

/// Login Response
@freezed
class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    @JsonKey(name: 'token_type') required String tokenType,
    @JsonKey(name: 'token') required String accessToken,
    required AuthContext context,
  }) = LoginResponseData;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

/// Auth Context (user, organization, role, permissions)
@freezed
class AuthContext with _$AuthContext {
  const factory AuthContext({
    required User user,
    Organization? organization,
    Role? role,
    required List<String> permissions,
  }) = AuthContextData;

  factory AuthContext.fromJson(Map<String, dynamic> json) =>
      _$AuthContextFromJson(json);
}

/// User Model
@freezed
class User with _$User {
  const factory User({
    required String id,
    required String name,
    required String email,
    String? avatar,
  }) = UserData;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

/// Organization Model
@freezed
class Organization with _$Organization {
  const factory Organization({
    required String id,
    required String name,
    required String code,
  }) = OrganizationData;

  factory Organization.fromJson(Map<String, dynamic> json) =>
      _$OrganizationFromJson(json);
}

/// Role Model
@freezed
class Role with _$Role {
  const factory Role({
    required String id,
    required String name,
    required String slug,
  }) = RoleData;

  factory Role.fromJson(Map<String, dynamic> json) => _$RoleFromJson(json);
}

/// Me Response (current user context)
@freezed
class MeResponse with _$MeResponse {
  const factory MeResponse({
    required User user,
    Organization? organization,
    Role? role,
    required List<String> permissions,
    @Default(<String, List<String>>{}) Map<String, List<String>> allowedActions,
  }) = MeResponseData;

  factory MeResponse.fromJson(Map<String, dynamic> json) =>
      _$MeResponseFromJson(json);
}

/// Dashboard Response
@freezed
class DashboardResponse with _$DashboardResponse {
  const factory DashboardResponse({
    required int totalWasteRecords,
    required int pendingApprovals,
    required int draftRecords,
    required int submittedRecords,
    required int approvedRecords,
    required int rejectedRecords,
    required int totalTransportations,
    required int pendingTransportations,
    required int dispatchedTransportations,
    required int deliveredTransportations,
  }) = DashboardResponseData;

  factory DashboardResponse.fromJson(Map<String, dynamic> json) =>
      _$DashboardResponseFromJson(json);
}

/// Lookups Response
@freezed
class LookupsResponse with _$LookupsResponse {
  const factory LookupsResponse({
    required List<WasteType> wasteTypes,
    required List<Vendor> vendors,
    required List<LookupOption> statusOptions,
  }) = LookupsResponseData;

  factory LookupsResponse.fromJson(Map<String, dynamic> json) =>
      _$LookupsResponseFromJson(json);
}

/// Lookup Option
@freezed
class LookupOption with _$LookupOption {
  const factory LookupOption({
    required String value,
    required String label,
  }) = LookupOptionData;

  factory LookupOption.fromJson(Map<String, dynamic> json) =>
      _$LookupOptionFromJson(json);
}

/// Waste Type Model
@freezed
class WasteType with _$WasteType {
  const factory WasteType({
    required String id,
    required String name,
    required String code,
    String? description,
    @Default(true) bool isActive,
  }) = WasteTypeData;

  factory WasteType.fromJson(Map<String, dynamic> json) =>
      _$WasteTypeFromJson(json);
}

/// Vendor Model
@freezed
class Vendor with _$Vendor {
  const factory Vendor({
    required String id,
    required String name,
    required String code,
    String? address,
    String? phone,
    String? email,
    @Default(true) bool isActive,
  }) = VendorData;

  factory Vendor.fromJson(Map<String, dynamic> json) => _$VendorFromJson(json);
}
