// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'valuation_insurance_sdui_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ValuationInsuranceSDUIResp _$ValuationInsuranceSDUIRespFromJson(
        Map<String, dynamic> json) =>
    ValuationInsuranceSDUIResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: ResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ValuationInsuranceSDUIRespToJson(
        ValuationInsuranceSDUIResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ResponseData _$ResponseDataFromJson(Map<String, dynamic> json) => ResponseData(
      title: json['title'] as String?,
      jsonKey: json['jsonKey'] as String?,
      fields: (json['fields'] as List<dynamic>)
          .map((e) => LeadFields.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseDataToJson(ResponseData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'jsonKey': instance.jsonKey,
      'fields': instance.fields,
    };
