// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_data_tables_detail_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MasterDataTablesDetailResp _$MasterDataTablesDetailRespFromJson(
        Map<String, dynamic> json) =>
    MasterDataTablesDetailResp(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>?)
          ?.map(
              (e) => MasterDataTablesDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MasterDataTablesDetailRespToJson(
        MasterDataTablesDetailResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

MasterDataTablesDetail _$MasterDataTablesDetailFromJson(
        Map<String, dynamic> json) =>
    MasterDataTablesDetail(
      id: json['id'] as String,
      jobName: json['jobName'] as String?,
      jobVersion: (json['jobVersion'] as num?)?.toInt(),
      s3Url: json['s3url'] as String?,
      description: json['description'] as String?,
      error: json['error'] as String?,
      active: json['active'] as bool?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$MasterDataTablesDetailToJson(
        MasterDataTablesDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'jobName': instance.jobName,
      'jobVersion': instance.jobVersion,
      's3url': instance.s3Url,
      'description': instance.description,
      'error': instance.error,
      'active': instance.active,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) =>
    ErrorResponse(
      code: json['code'] as String?,
      messages: (json['messages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ErrorResponseToJson(ErrorResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'messages': instance.messages,
    };
