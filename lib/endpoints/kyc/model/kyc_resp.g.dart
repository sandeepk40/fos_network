// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KYCResp _$KYCRespFromJson(Map<String, dynamic> json) => KYCResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] as String?,
    );

Map<String, dynamic> _$KYCRespToJson(KYCResp instance) => <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
