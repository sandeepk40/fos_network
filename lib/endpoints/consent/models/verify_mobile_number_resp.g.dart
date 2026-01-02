// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_mobile_number_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyMobileNumberResp _$VerifyMobileNumberRespFromJson(
        Map<String, dynamic> json) =>
    VerifyMobileNumberResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : ResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerifyMobileNumberRespToJson(
        VerifyMobileNumberResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

ResponseData _$ResponseDataFromJson(Map<String, dynamic> json) => ResponseData(
      status: json['status'] as String,
    );

Map<String, dynamic> _$ResponseDataToJson(ResponseData instance) =>
    <String, dynamic>{
      'status': instance.status,
    };
