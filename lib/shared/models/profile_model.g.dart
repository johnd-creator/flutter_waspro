// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileResponseDataImpl _$$ProfileResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$ProfileResponseDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatar: json['avatar'] as String?,
      phone: json['phone'] as String,
      address: json['address'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ProfileResponseDataImplToJson(
        _$ProfileResponseDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'avatar': instance.avatar,
      'phone': instance.phone,
      'address': instance.address,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

_$UpdateProfileRequestDataImpl _$$UpdateProfileRequestDataImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateProfileRequestDataImpl(
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] as String?,
    );

Map<String, dynamic> _$$UpdateProfileRequestDataImplToJson(
        _$UpdateProfileRequestDataImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': instance.phone,
      'address': instance.address,
    };

_$ChangePasswordRequestDataImpl _$$ChangePasswordRequestDataImplFromJson(
        Map<String, dynamic> json) =>
    _$ChangePasswordRequestDataImpl(
      currentPassword: json['currentPassword'] as String,
      newPassword: json['newPassword'] as String,
      newPasswordConfirmation: json['newPasswordConfirmation'] as String,
    );

Map<String, dynamic> _$$ChangePasswordRequestDataImplToJson(
        _$ChangePasswordRequestDataImpl instance) =>
    <String, dynamic>{
      'currentPassword': instance.currentPassword,
      'newPassword': instance.newPassword,
      'newPasswordConfirmation': instance.newPasswordConfirmation,
    };
