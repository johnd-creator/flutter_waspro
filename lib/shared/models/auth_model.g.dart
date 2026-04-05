// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginRequestDataImpl _$$LoginRequestDataImplFromJson(
        Map<String, dynamic> json) =>
    _$LoginRequestDataImpl(
      email: json['email'] as String,
      password: json['password'] as String,
      deviceName: json['deviceName'] as String? ?? 'flutter-mobile',
    );

Map<String, dynamic> _$$LoginRequestDataImplToJson(
        _$LoginRequestDataImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'deviceName': instance.deviceName,
    };

_$LoginResponseDataImpl _$$LoginResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$LoginResponseDataImpl(
      tokenType: json['token_type'] as String,
      accessToken: json['token'] as String,
      context: AuthContext.fromJson(json['context'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$LoginResponseDataImplToJson(
        _$LoginResponseDataImpl instance) =>
    <String, dynamic>{
      'token_type': instance.tokenType,
      'token': instance.accessToken,
      'context': instance.context,
    };

_$AuthContextDataImpl _$$AuthContextDataImplFromJson(
        Map<String, dynamic> json) =>
    _$AuthContextDataImpl(
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      organization: json['organization'] == null
          ? null
          : Organization.fromJson(json['organization'] as Map<String, dynamic>),
      role: json['role'] == null
          ? null
          : Role.fromJson(json['role'] as Map<String, dynamic>),
      permissions: (json['permissions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$AuthContextDataImplToJson(
        _$AuthContextDataImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'organization': instance.organization,
      'role': instance.role,
      'permissions': instance.permissions,
    };

_$UserDataImpl _$$UserDataImplFromJson(Map<String, dynamic> json) =>
    _$UserDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$$UserDataImplToJson(_$UserDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'avatar': instance.avatar,
    };

_$OrganizationDataImpl _$$OrganizationDataImplFromJson(
        Map<String, dynamic> json) =>
    _$OrganizationDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$$OrganizationDataImplToJson(
        _$OrganizationDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
    };

_$RoleDataImpl _$$RoleDataImplFromJson(Map<String, dynamic> json) =>
    _$RoleDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String,
    );

Map<String, dynamic> _$$RoleDataImplToJson(_$RoleDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
    };

_$MeResponseDataImpl _$$MeResponseDataImplFromJson(Map<String, dynamic> json) =>
    _$MeResponseDataImpl(
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      organization: json['organization'] == null
          ? null
          : Organization.fromJson(json['organization'] as Map<String, dynamic>),
      role: json['role'] == null
          ? null
          : Role.fromJson(json['role'] as Map<String, dynamic>),
      permissions: (json['permissions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      allowedActions: (json['allowedActions'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
                k, (e as List<dynamic>).map((e) => e as String).toList()),
          ) ??
          const <String, List<String>>{},
    );

Map<String, dynamic> _$$MeResponseDataImplToJson(
        _$MeResponseDataImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'organization': instance.organization,
      'role': instance.role,
      'permissions': instance.permissions,
      'allowedActions': instance.allowedActions,
    };

_$DashboardResponseDataImpl _$$DashboardResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$DashboardResponseDataImpl(
      totalWasteRecords: (json['totalWasteRecords'] as num).toInt(),
      pendingApprovals: (json['pendingApprovals'] as num).toInt(),
      draftRecords: (json['draftRecords'] as num).toInt(),
      submittedRecords: (json['submittedRecords'] as num).toInt(),
      approvedRecords: (json['approvedRecords'] as num).toInt(),
      rejectedRecords: (json['rejectedRecords'] as num).toInt(),
      totalTransportations: (json['totalTransportations'] as num).toInt(),
      pendingTransportations: (json['pendingTransportations'] as num).toInt(),
      dispatchedTransportations:
          (json['dispatchedTransportations'] as num).toInt(),
      deliveredTransportations:
          (json['deliveredTransportations'] as num).toInt(),
    );

Map<String, dynamic> _$$DashboardResponseDataImplToJson(
        _$DashboardResponseDataImpl instance) =>
    <String, dynamic>{
      'totalWasteRecords': instance.totalWasteRecords,
      'pendingApprovals': instance.pendingApprovals,
      'draftRecords': instance.draftRecords,
      'submittedRecords': instance.submittedRecords,
      'approvedRecords': instance.approvedRecords,
      'rejectedRecords': instance.rejectedRecords,
      'totalTransportations': instance.totalTransportations,
      'pendingTransportations': instance.pendingTransportations,
      'dispatchedTransportations': instance.dispatchedTransportations,
      'deliveredTransportations': instance.deliveredTransportations,
    };

_$LookupsResponseDataImpl _$$LookupsResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$LookupsResponseDataImpl(
      wasteTypes: (json['wasteTypes'] as List<dynamic>)
          .map((e) => WasteType.fromJson(e as Map<String, dynamic>))
          .toList(),
      vendors: (json['vendors'] as List<dynamic>)
          .map((e) => Vendor.fromJson(e as Map<String, dynamic>))
          .toList(),
      statusOptions: (json['statusOptions'] as List<dynamic>)
          .map((e) => LookupOption.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$LookupsResponseDataImplToJson(
        _$LookupsResponseDataImpl instance) =>
    <String, dynamic>{
      'wasteTypes': instance.wasteTypes,
      'vendors': instance.vendors,
      'statusOptions': instance.statusOptions,
    };

_$LookupOptionDataImpl _$$LookupOptionDataImplFromJson(
        Map<String, dynamic> json) =>
    _$LookupOptionDataImpl(
      value: json['value'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _$$LookupOptionDataImplToJson(
        _$LookupOptionDataImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
    };

_$WasteTypeDataImpl _$$WasteTypeDataImplFromJson(Map<String, dynamic> json) =>
    _$WasteTypeDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      description: json['description'] as String?,
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$WasteTypeDataImplToJson(_$WasteTypeDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'description': instance.description,
      'isActive': instance.isActive,
    };

_$VendorDataImpl _$$VendorDataImplFromJson(Map<String, dynamic> json) =>
    _$VendorDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$VendorDataImplToJson(_$VendorDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'address': instance.address,
      'phone': instance.phone,
      'email': instance.email,
      'isActive': instance.isActive,
    };
