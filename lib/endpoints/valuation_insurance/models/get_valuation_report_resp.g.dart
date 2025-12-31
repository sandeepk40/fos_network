// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_valuation_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetValuationReportResp _$GetValuationReportRespFromJson(
        Map<String, dynamic> json) =>
    GetValuationReportResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: ExternalValuationRespData.fromJson(
          json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetValuationReportRespToJson(
        GetValuationReportResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ExternalValuationRespData _$ExternalValuationRespDataFromJson(
        Map<String, dynamic> json) =>
    ExternalValuationRespData(
      valuationAmount: json['valuationAmount'] as String?,
      reportPdfUrl: json['reportPdfUrl'] as String?,
      valuationDate: json['valuationDate'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ExternalValuationRespDataToJson(
        ExternalValuationRespData instance) =>
    <String, dynamic>{
      'valuationAmount': instance.valuationAmount,
      'reportPdfUrl': instance.reportPdfUrl,
      'valuationDate': instance.valuationDate,
      'message': instance.message,
    };
