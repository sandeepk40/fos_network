// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disbursement_basic_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DisbursementBasicResp _$DisbursementBasicRespFromJson(
        Map<String, dynamic> json) =>
    DisbursementBasicResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] as String? ?? "",
    );

Map<String, dynamic> _$DisbursementBasicRespToJson(
        DisbursementBasicResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
