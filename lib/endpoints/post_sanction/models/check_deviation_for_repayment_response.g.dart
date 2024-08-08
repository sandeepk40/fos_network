// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_deviation_for_repayment_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckDeviationForRepaymentResponse _$CheckDeviationForRepaymentResponseFromJson(
        Map<String, dynamic> json) =>
    CheckDeviationForRepaymentResponse(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : CheckDeviationForRepaymentData.fromJson(
              json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CheckDeviationForRepaymentResponseToJson(
        CheckDeviationForRepaymentResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

CheckDeviationForRepaymentData _$CheckDeviationForRepaymentDataFromJson(
        Map<String, dynamic> json) =>
    CheckDeviationForRepaymentData(
      isDeviationRequired: json['isDeviationRequired'] as bool,
      deviationMessage: json['deviationMessage'] as String? ?? '',
      deviationType: json['deviationType'] as String? ?? '',
      deviationCode: json['deviationCode'] as String? ?? '',
      deviationAuthorityLevel: json['deviationAuthorityLevel'] as String? ?? '',
    );

Map<String, dynamic> _$CheckDeviationForRepaymentDataToJson(
        CheckDeviationForRepaymentData instance) =>
    <String, dynamic>{
      'isDeviationRequired': instance.isDeviationRequired,
      'deviationMessage': instance.deviationMessage,
      'deviationType': instance.deviationType,
      'deviationCode': instance.deviationCode,
      'deviationAuthorityLevel': instance.deviationAuthorityLevel,
    };
