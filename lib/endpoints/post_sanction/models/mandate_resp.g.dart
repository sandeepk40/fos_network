// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mandate_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MandateResp _$MandateRespFromJson(Map<String, dynamic> json) => MandateResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : DataResponse.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MandateRespToJson(MandateResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

DataResponse _$DataResponseFromJson(Map<String, dynamic> json) => DataResponse(
      messages:
          (json['messages'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$DataResponseToJson(DataResponse instance) =>
    <String, dynamic>{
      'messages': instance.messages,
    };
