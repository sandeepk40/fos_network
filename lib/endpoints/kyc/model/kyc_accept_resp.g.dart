// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_accept_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KycAcceptResp _$KycAcceptRespFromJson(Map<String, dynamic> json) =>
    KycAcceptResp(
      status: json['status'] as String,
      data: json['data'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KycAcceptRespToJson(KycAcceptResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
