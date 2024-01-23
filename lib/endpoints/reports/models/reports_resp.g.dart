// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportsResp _$ReportsRespFromJson(Map<String, dynamic> json) => ReportsResp(
      status: json['status'] as String,
      reports: (json['data'] as List<dynamic>)
          .map((e) => ReportData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReportsRespToJson(ReportsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.reports,
    };

ReportData _$ReportDataFromJson(Map<String, dynamic> json) => ReportData(
      title: json['title'] as String,
      reportType: json['reportType'] as String,
      availableStatus: json['availableStatus'] as bool,
      contentType: json['contentType'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$ReportDataToJson(ReportData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'reportType': instance.reportType,
      'availableStatus': instance.availableStatus,
      'contentType': instance.contentType,
      'url': instance.url,
    };
