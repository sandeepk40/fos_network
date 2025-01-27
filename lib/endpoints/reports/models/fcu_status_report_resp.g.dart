// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fcu_status_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FcuStatusReportResp _$FcuStatusReportRespFromJson(Map<String, dynamic> json) =>
    FcuStatusReportResp(
      status: json['req_status'] as String,
      reportsData: (json['report_data'] as List<dynamic>)
          .map((e) => FCUStatusReportData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FcuStatusReportRespToJson(
        FcuStatusReportResp instance) =>
    <String, dynamic>{
      'req_status': instance.status,
      'report_data': instance.reportsData,
    };

FCUStatusReportData _$FCUStatusReportDataFromJson(Map<String, dynamic> json) =>
    FCUStatusReportData(
      title: json['title'] as String?,
      reportUrl: json['report_url'] as String?,
      reportDetails: (json['report_details'] as List<dynamic>)
          .map((e) => ReportDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FCUStatusReportDataToJson(
        FCUStatusReportData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'report_url': instance.reportUrl,
      'report_details': instance.reportDetails,
    };

ReportDetails _$ReportDetailsFromJson(Map<String, dynamic> json) =>
    ReportDetails(
      title: json['title'] as String?,
      value: json['value'] as String?,
    );

Map<String, dynamic> _$ReportDetailsToJson(ReportDetails instance) =>
    <String, dynamic>{
      'title': instance.title,
      'value': instance.value,
    };
