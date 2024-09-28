// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_verification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KycVerificationResponse _$KycVerificationResponseFromJson(
        Map<String, dynamic> json) =>
    KycVerificationResponse(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : KycVerificationData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..errorCode = json['errorCode'] as String
      ..errorResponse = json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>);

Map<String, dynamic> _$KycVerificationResponseToJson(
        KycVerificationResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

KycVerificationData _$KycVerificationDataFromJson(Map<String, dynamic> json) =>
    KycVerificationData(
      message: json['message'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$KycVerificationDataToJson(
        KycVerificationData instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
    };
