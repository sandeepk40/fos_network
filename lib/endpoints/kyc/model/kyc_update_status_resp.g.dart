// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_update_status_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KycUpdateStatusResp _$KycUpdateStatusRespFromJson(Map<String, dynamic> json) =>
    KycUpdateStatusResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KycUpdateStatusRespToJson(
        KycUpdateStatusResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      message: json['message'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
    };
