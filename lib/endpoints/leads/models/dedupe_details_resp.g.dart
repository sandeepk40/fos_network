// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dedupe_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EligibilityMessage _$EligibilityMessageFromJson(Map<String, dynamic> json) =>
    EligibilityMessage(
      apiName: json['apiName'] as String,
      message: json['data'] as String,
    );

Map<String, dynamic> _$EligibilityMessageToJson(EligibilityMessage instance) =>
    <String, dynamic>{
      'apiName': instance.apiName,
      'data': instance.message,
    };

DedupeDetailsRespV2 _$DedupeDetailsRespV2FromJson(Map<String, dynamic> json) =>
    DedupeDetailsRespV2(
      status: json['status'] as String,
      data: const DedupeDataConverter().fromJson(json['data']),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DedupeDetailsRespV2ToJson(
        DedupeDetailsRespV2 instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': const DedupeDataConverter().toJson(instance.data),
      'errorResponse': instance.errorResponse,
    };

DedupeDetailsRespV1 _$DedupeDetailsRespV1FromJson(Map<String, dynamic> json) =>
    DedupeDetailsRespV1(
      data: json['data'] == null
          ? null
          : ProbableMatch.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DedupeDetailsRespV1ToJson(
        DedupeDetailsRespV1 instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

DedupeDetailsResp _$DedupeDetailsRespFromJson(Map<String, dynamic> json) =>
    DedupeDetailsResp(
      data: json['data'] == null
          ? null
          : DedupeDetailRespData.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DedupeDetailsRespToJson(DedupeDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
