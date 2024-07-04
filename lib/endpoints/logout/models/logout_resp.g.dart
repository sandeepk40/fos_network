// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logout_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogoutResp _$LogoutRespFromJson(Map<String, dynamic> json) => LogoutResp(
      status: json['status'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] as String? ?? "",
    );

Map<String, dynamic> _$LogoutRespToJson(LogoutResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
