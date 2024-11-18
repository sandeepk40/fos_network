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
      mobileNo: json['mobileNo'] as String?,
    );

Map<String, dynamic> _$UserInfoModelToJson(UserInfoModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'sub': instance.sub,
      'mobileNo': instance.mobileNo,
    };
