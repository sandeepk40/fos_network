// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportsResp _$ReportsRespFromJson(Map<String, dynamic> json) => ReportsResp(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>?)
          ?.map(
              (e) => IndividualEntityReport.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReportsRespToJson(ReportsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

IndividualEntityReport _$IndividualEntityReportFromJson(
        Map<String, dynamic> json) =>
    IndividualEntityReport(
      name: json['name'] as String?,
      customerId: json['customerId'] as String?,
      reports: (json['reports'] as List<dynamic>?)
          ?.map((e) => ReportData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$IndividualEntityReportToJson(
        IndividualEntityReport instance) =>
    <String, dynamic>{
      'name': instance.name,
      'customerId': instance.customerId,
      'reports': instance.reports,
    };

ReportData _$ReportDataFromJson(Map<String, dynamic> json) => ReportData(
      reportType: json['reportType'] as String?,
      title: json['title'] as String?,
      availableStatus: json['availableStatus'] as bool?,
      contentType: json['contentType'] as String?,
      url: json['url'] as String?,
    );

Map<String, dynamic> _$ReportDataToJson(ReportData instance) =>
    <String, dynamic>{
      'reportType': instance.reportType,
      'title': instance.title,
      'availableStatus': instance.availableStatus,
      'contentType': instance.contentType,
      'url': instance.url,
    };
