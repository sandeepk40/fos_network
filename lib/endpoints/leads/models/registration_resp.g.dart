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
    );

Map<String, dynamic> _$RegistrationRespToJson(RegistrationResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
