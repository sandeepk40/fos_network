// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_verification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountVerificationResponse _$AccountVerificationResponseFromJson(
        Map<String, dynamic> json) =>
    AccountVerificationResponse(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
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
      accountName: json['accountName'] as String?,
      accountHolderName: json['accountHolderName'] as String?,
      accountNumber: json['accountNumber'] as String?,
      ifscCode: json['ifscCode'] as String?,
      nameMatchStrength: json['nameMatchStrength'] as String?,
      responseMessage: json['responseMessage'] as String?,
      accountVerificationState: $enumDecodeNullable(
          _$AccountVerificationStateEnumMap, json['accountVerificationState']),
      karzaStatusCode: json['karzaStatusCode'] as String?,
      active: json['active'] as bool?,
      retryAllowed: json['retryAllowed'] as bool?,
    );

Map<String, dynamic> _$AccountVerificationDataToJson(
        AccountVerificationData instance) =>
    <String, dynamic>{
      'accountName': instance.accountName,
      'accountHolderName': instance.accountHolderName,
      'accountNumber': instance.accountNumber,
      'ifscCode': instance.ifscCode,
      'nameMatchStrength': instance.nameMatchStrength,
      'responseMessage': instance.responseMessage,
      'accountVerificationState':
          _$AccountVerificationStateEnumMap[instance.accountVerificationState],
      'karzaStatusCode': instance.karzaStatusCode,
      'active': instance.active,
      'retryAllowed': instance.retryAllowed,
    };

const _$AccountVerificationStateEnumMap = {
  AccountVerificationState.KARZA_VERIFICATION_FAILED:
      'KARZA_VERIFICATION_FAILED',
  AccountVerificationState.KARZA_API_FAILED: 'KARZA_API_FAILED',
  AccountVerificationState.FUNCTIONAL_FAILURE_MAX_REACHED:
      'FUNCTIONAL_FAILURE_MAX_REACHED',
  AccountVerificationState.TECHNICAL_FAILURE_MAX_REACHED:
      'TECHNICAL_FAILURE_MAX_REACHED',
  AccountVerificationState.SUCCESS_MAX_REACHED: 'SUCCESS_MAX_REACHED',
  AccountVerificationState.KARZA_VERIFICATION_SUCCESSFUL:
      'KARZA_VERIFICATION_SUCCESSFUL',
  AccountVerificationState.POSIDEX_API_FAILED: 'POSIDEX_API_FAILED',
  AccountVerificationState.NAME_MATCH_SUCCESSFUL: 'NAME_MATCH_SUCCESSFUL',
  AccountVerificationState.NAME_MISMATCH: 'NAME_MISMATCH',
  AccountVerificationState.NAME_MATCH_FAILED: 'NAME_MATCH_FAILED',
  AccountVerificationState.KARZA_BANK_NOT_FOUND: 'KARZA_BANK_NOT_FOUND',
};
