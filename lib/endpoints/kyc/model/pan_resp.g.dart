// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pan_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PanResp _$PanRespFromJson(Map<String, dynamic> json) => PanResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PanRespToJson(PanResp instance) => <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
