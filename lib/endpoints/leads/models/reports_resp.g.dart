// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportsResp _$ReportsRespFromJson(Map<String, dynamic> json) => ReportsResp(
      reports: (json['reports'] as List<dynamic>)
          .map((e) => ReportData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReportsRespToJson(ReportsResp instance) =>
    <String, dynamic>{
      'reports': instance.reports,
    };

ReportData _$ReportDataFromJson(Map<String, dynamic> json) => ReportData(
      report: json['report'] as String,
      available: json['available'] as bool,
      type: json['type'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$ReportDataToJson(ReportData instance) =>
    <String, dynamic>{
      'report': instance.report,
      'available': instance.available,
      'type': instance.type,
      'url': instance.url,
    };
