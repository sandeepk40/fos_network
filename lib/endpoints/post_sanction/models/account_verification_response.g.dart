// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_verification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountVerificationResponse _$AccountVerificationResponseFromJson(
        Map<String, dynamic> json) =>
    AccountVerificationResponse(
      json['status'] as String,
      json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      json['data'] == null
          ? null
          : AccountVerificationData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountVerificationResponseToJson(
        AccountVerificationResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

AccountVerificationData _$AccountVerificationDataFromJson(
        Map<String, dynamic> json) =>
    AccountVerificationData(
      json['accountName'] as String?,
      json['accountNumber'] as String?,
      json['ifscCode'] as String?,
      json['nameMatchStrength'] as String?,
      json['responseMessage'] as String?,
      json['accountVerificationState'] as String?,
      json['karzaStatusCode'] as String?,
      json['active'] as bool?,
      json['retryAllowed'] as bool?,
    );

Map<String, dynamic> _$AccountVerificationDataToJson(
        AccountVerificationData instance) =>
    <String, dynamic>{
      'accountName': instance.accountName,
      'accountNumber': instance.accountNumber,
      'ifscCode': instance.ifscCode,
      'nameMatchStrength': instance.nameMatchStrength,
      'responseMessage': instance.responseMessage,
      'accountVerificationState': instance.accountVerificationState,
      'karzaStatusCode': instance.karzaStatusCode,
      'active': instance.active,
      'retryAllowed': instance.retryAllowed,
    };
