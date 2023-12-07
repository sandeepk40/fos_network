// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserInfoModel _$UserInfoModelFromJson(Map<String, dynamic> json) =>
    UserInfoModel(
      name: json['name'] as String?,
      email: json['email'] as String?,
      sub: json['sub'] as String?,
      atHash: json['at_hash'] as String?,
      iss: json['iss'] as String?,
      jti: json['jti'] as String?,
      nonce: json['nonce'] as String?,
      preferredUsername: json['preferred_username'] as String?,
      sId: json['sid'] as String?,
      uniqueName: json['unique_name'] as String?,
      upn: json['UPN'] as String?,
    );

Map<String, dynamic> _$UserInfoModelToJson(UserInfoModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'sub': instance.sub,
      'at_hash': instance.atHash,
      'iss': instance.iss,
      'jti': instance.jti,
      'nonce': instance.nonce,
      'preferred_username': instance.preferredUsername,
      'sid': instance.sId,
      'unique_name': instance.uniqueName,
      'UPN': instance.upn,
    };
