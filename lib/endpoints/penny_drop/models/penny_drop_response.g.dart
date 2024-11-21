// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'penny_drop_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PennyDropResponse _$PennyDropResponseFromJson(Map<String, dynamic> json) =>
    PennyDropResponse(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      pennyDropData: json['data'] == null
          ? null
          : PennyDropData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PennyDropResponseToJson(PennyDropResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.pennyDropData,
    };

PennyDropData _$PennyDropDataFromJson(Map<String, dynamic> json) =>
    PennyDropData(
      accountName: json['accountName'] as String?,
      accountHolderName: json['accountHolderName'] as String?,
      accountNumber: json['accountNumber'] as String?,
      ifscCode: json['ifscCode'] as String?,
      nameMatchStrength: json['nameMatchStrength'] as String?,
      responseMessage: json['responseMessage'] as String?,
      accountVerificationState: $enumDecodeNullable(
          _$PennyDropStateEnumMap, json['accountVerificationState']),
      karzaStatusCode: json['karzaStatusCode'] as String?,
      active: json['active'] as bool?,
      retryAllowed: json['retryAllowed'] as bool?,
    );

Map<String, dynamic> _$PennyDropDataToJson(PennyDropData instance) =>
    <String, dynamic>{
      'accountName': instance.accountName,
      'accountHolderName': instance.accountHolderName,
      'accountNumber': instance.accountNumber,
      'ifscCode': instance.ifscCode,
      'nameMatchStrength': instance.nameMatchStrength,
      'responseMessage': instance.responseMessage,
      'accountVerificationState':
          _$PennyDropStateEnumMap[instance.accountVerificationState],
      'karzaStatusCode': instance.karzaStatusCode,
      'active': instance.active,
      'retryAllowed': instance.retryAllowed,
    };

const _$PennyDropStateEnumMap = {
  PennyDropState.KARZA_VERIFICATION_FAILED: 'KARZA_VERIFICATION_FAILED',
  PennyDropState.KARZA_API_FAILED: 'KARZA_API_FAILED',
  PennyDropState.FUNCTIONAL_FAILURE_MAX_REACHED:
      'FUNCTIONAL_FAILURE_MAX_REACHED',
  PennyDropState.TECHNICAL_FAILURE_MAX_REACHED: 'TECHNICAL_FAILURE_MAX_REACHED',
  PennyDropState.SUCCESS_MAX_REACHED: 'SUCCESS_MAX_REACHED',
  PennyDropState.KARZA_VERIFICATION_SUCCESSFUL: 'KARZA_VERIFICATION_SUCCESSFUL',
  PennyDropState.POSIDEX_API_FAILED: 'POSIDEX_API_FAILED',
  PennyDropState.NAME_MATCH_SUCCESSFUL: 'NAME_MATCH_SUCCESSFUL',
  PennyDropState.NAME_MISMATCH: 'NAME_MISMATCH',
  PennyDropState.NAME_MATCH_FAILED: 'NAME_MATCH_FAILED',
  PennyDropState.KARZA_BANK_NOT_FOUND: 'KARZA_BANK_NOT_FOUND',
};
