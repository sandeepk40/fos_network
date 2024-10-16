// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_valuation_insurance_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitValuationInsuranceResp _$SubmitValuationInsuranceRespFromJson(
        Map<String, dynamic> json) =>
    SubmitValuationInsuranceResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] as String?,
    );

Map<String, dynamic> _$SubmitValuationInsuranceRespToJson(
        SubmitValuationInsuranceResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
