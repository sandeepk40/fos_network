// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegistrationReq _$RegistrationReqFromJson(Map<String, dynamic> json) =>
    RegistrationReq(
      deviceId: json['deviceId'] as String,
      osVersion: json['osVersion'] as String,
      platform: json['platform'] as String,
      pushToken: json['pushToken'] as String,
      make: json['make'] as String,
      model: json['model'] as String,
      isApnsTestToken: json['isApnsTestToken'] as bool,
      overridee: json['override'] as bool,
    );

Map<String, dynamic> _$RegistrationReqToJson(RegistrationReq instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'osVersion': instance.osVersion,
      'platform': instance.platform,
      'pushToken': instance.pushToken,
      'make': instance.make,
      'model': instance.model,
      'isApnsTestToken': instance.isApnsTestToken,
      'override': instance.overridee,
    };
