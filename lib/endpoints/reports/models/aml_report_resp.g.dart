// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aml_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AMLReportResp _$AMLReportRespFromJson(Map<String, dynamic> json) =>
    AMLReportResp(
      json['status'] as String,
      AMLReportData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AMLReportRespToJson(AMLReportResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

AMLReportData _$AMLReportDataFromJson(Map<String, dynamic> json) =>
    AMLReportData(
      name: json['name'] as String?,
      match: json['match'] as bool,
    );

Map<String, dynamic> _$AMLReportDataToJson(AMLReportData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'match': instance.match,
    };
