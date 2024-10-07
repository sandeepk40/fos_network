// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_cpv_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitCpvResp _$SubmitCpvRespFromJson(Map<String, dynamic> json) =>
    SubmitCpvResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubmitCpvRespToJson(SubmitCpvResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
