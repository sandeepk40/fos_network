// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dedupe_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DedupeDetailsResp _$DedupeDetailsRespFromJson(Map<String, dynamic> json) =>
    DedupeDetailsResp(
      data: json['data'] == null
          ? null
          : ProbableMatch.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DedupeDetailsRespToJson(DedupeDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
