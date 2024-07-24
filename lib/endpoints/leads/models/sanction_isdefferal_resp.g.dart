// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sanction_isdefferal_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SanctionIsDefferalPresentResp _$SanctionIsDefferalPresentRespFromJson(
        Map<String, dynamic> json) =>
    SanctionIsDefferalPresentResp(
      status: json['status'] as String,
      data: json['data'] as bool,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SanctionIsDefferalPresentRespToJson(
        SanctionIsDefferalPresentResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
