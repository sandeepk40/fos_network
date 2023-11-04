// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consent_link_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsentLinkResp _$ConsentLinkRespFromJson(Map<String, dynamic> json) =>
    ConsentLinkResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] as String? ?? "",
    );

Map<String, dynamic> _$ConsentLinkRespToJson(ConsentLinkResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
