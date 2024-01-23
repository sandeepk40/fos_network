// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bureau_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BureauReportResponse _$BureauReportResponseFromJson(
        Map<String, dynamic> json) =>
    BureauReportResponse(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : DataResponse.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BureauReportResponseToJson(
        BureauReportResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

DataResponse _$DataResponseFromJson(Map<String, dynamic> json) => DataResponse(
      document: json['document'] as String,
    );

Map<String, dynamic> _$DataResponseToJson(DataResponse instance) =>
    <String, dynamic>{
      'document': instance.document,
    };
