// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_request_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeRequestResp _$ChangeRequestRespFromJson(Map<String, dynamic> json) =>
    ChangeRequestResp(
      data: json['data'] == null
          ? null
          : OfferData.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChangeRequestRespToJson(ChangeRequestResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
