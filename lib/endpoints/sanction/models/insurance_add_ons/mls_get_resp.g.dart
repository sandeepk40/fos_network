// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mls_get_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MlsGetResp _$MlsGetRespFromJson(Map<String, dynamic> json) => MlsGetResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : MlsReq.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MlsGetRespToJson(MlsGetResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
