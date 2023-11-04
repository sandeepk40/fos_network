// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sanction_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SanctionDetailsResp _$SanctionDetailsRespFromJson(Map<String, dynamic> json) =>
    SanctionDetailsResp(
      status: json['status'] as String,
      data: json['data'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SanctionDetailsRespToJson(
        SanctionDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
