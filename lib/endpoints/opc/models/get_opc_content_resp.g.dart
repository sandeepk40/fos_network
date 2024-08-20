// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_opc_content_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOPCContentResp _$GetOPCContentRespFromJson(Map<String, dynamic> json) =>
    GetOPCContentResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : OPCContentData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetOPCContentRespToJson(GetOPCContentResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

OPCContentData _$OPCContentDataFromJson(Map<String, dynamic> json) =>
    OPCContentData(
      content: json['content'] as String,
      version: json['version'] as String,
    );

Map<String, dynamic> _$OPCContentDataToJson(OPCContentData instance) =>
    <String, dynamic>{
      'content': instance.content,
      'version': instance.version,
    };
