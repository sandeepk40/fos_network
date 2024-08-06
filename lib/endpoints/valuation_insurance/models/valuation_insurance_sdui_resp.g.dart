// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'valuation_insurance_sdui_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ValuationInsuranceSDUIResp _$ValuationInsuranceSDUIRespFromJson(
        Map<String, dynamic> json) =>
    ValuationInsuranceSDUIResp(
      status: json['status'] as String,
      fields: (json['fields'] as List<dynamic>)
          .map((e) => LeadFields.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ValuationInsuranceSDUIRespToJson(
        ValuationInsuranceSDUIResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'fields': instance.fields,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
