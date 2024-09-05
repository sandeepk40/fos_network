// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_dde_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveDDEResponse _$SaveDDEResponseFromJson(Map<String, dynamic> json) =>
    SaveDDEResponse(
      data: json['data'] == null
          ? null
          : DedupeDetailRespData.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SaveDDEResponseToJson(SaveDDEResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
