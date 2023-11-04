// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mpin_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MPINResp _$MPINRespFromJson(Map<String, dynamic> json) => MPINResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MPINRespToJson(MPINResp instance) => <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
