// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vahan_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VahanReportResponse _$VahanReportResponseFromJson(Map<String, dynamic> json) =>
    VahanReportResponse(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : VahanReportData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VahanReportResponseToJson(
        VahanReportResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
