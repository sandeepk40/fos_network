// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'opc_submit_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOPCContentResp _$GetOPCContentRespFromJson(Map<String, dynamic> json) =>
    GetOPCContentResp(
      status: json['status'] as String,
      data: OPCContentData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetOPCContentRespToJson(GetOPCContentResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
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
