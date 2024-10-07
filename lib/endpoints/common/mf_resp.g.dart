// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfResponse _$MfResponseFromJson(Map<String, dynamic> json) => MfResponse(
      status: json['status'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MfResponseToJson(MfResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
