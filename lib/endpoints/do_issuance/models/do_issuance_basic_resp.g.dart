// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'do_issuance_basic_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoIssuanceBasicResp _$DoIssuanceBasicRespFromJson(Map<String, dynamic> json) =>
    DoIssuanceBasicResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] as String? ?? "",
    );

Map<String, dynamic> _$DoIssuanceBasicRespToJson(
        DoIssuanceBasicResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
