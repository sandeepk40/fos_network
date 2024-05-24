// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegistrationResp _$RegistrationRespFromJson(Map<String, dynamic> json) =>
    RegistrationResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    )..data = json['data'] == null
        ? null
        : RegistrationData.fromJson(json['data'] as Map<String, dynamic>);

Map<String, dynamic> _$RegistrationRespToJson(RegistrationResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

RegistrationData _$RegistrationDataFromJson(Map<String, dynamic> json) =>
    RegistrationData(
      minimumVersion: MinimumVersion.fromJson(
          json['minimumVersion'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RegistrationDataToJson(RegistrationData instance) =>
    <String, dynamic>{
      'minimumVersion': instance.minimumVersion,
    };

MinimumVersion _$MinimumVersionFromJson(Map<String, dynamic> json) =>
    MinimumVersion(
      ios: json['ios'] as String,
      android: json['android'] as String,
    );

Map<String, dynamic> _$MinimumVersionToJson(MinimumVersion instance) =>
    <String, dynamic>{
      'android': instance.android,
      'ios': instance.ios,
    };
