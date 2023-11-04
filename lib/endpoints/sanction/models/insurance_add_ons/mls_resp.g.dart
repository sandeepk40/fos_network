// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mls_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MlsResp _$MlsRespFromJson(Map<String, dynamic> json) => MlsResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MlsRespToJson(MlsResp instance) => <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
