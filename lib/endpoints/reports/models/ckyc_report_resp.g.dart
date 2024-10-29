// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ckyc_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CKYCReportsResp _$CKYCReportsRespFromJson(Map<String, dynamic> json) =>
    CKYCReportsResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      reports: json['data'] == null
          ? null
          : CKYCReportData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CKYCReportsRespToJson(CKYCReportsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.reports,
    };

CKYCReportData _$CKYCReportDataFromJson(Map<String, dynamic> json) =>
    CKYCReportData(
      reqStatus: json['req_status'] as String?,
      kycStatus: json['kyc_status'] as String?,
      kycMode: json['kyc_mode'] as String?,
      kycRemarks: json['kyc_remarks'] as String?,
      mobileNumber: json['mobile_number'] as String?,
      applicationId: json['application_id'] as String?,
      ckycNumber: json['ckyc_number'] as String?,
      ckycIdType: json['ckyc_id_type'] as String?,
      entityType: json['entity_type'] as String?,
      pan: json['pan'] as String?,
      kycData: (json['kyc_data'] as List<dynamic>)
          .map((e) => KycData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CKYCReportDataToJson(CKYCReportData instance) =>
    <String, dynamic>{
      'req_status': instance.reqStatus,
      'kyc_status': instance.kycStatus,
      'kyc_mode': instance.kycMode,
      'kyc_remarks': instance.kycRemarks,
      'mobile_number': instance.mobileNumber,
      'application_id': instance.applicationId,
      'pan': instance.pan,
      'entity_type': instance.entityType,
      'ckyc_id_type': instance.ckycIdType,
      'ckyc_number': instance.ckycNumber,
      'kyc_data': instance.kycData,
    };

KycData _$KycDataFromJson(Map<String, dynamic> json) => KycData(
      title: json['title'] as String?,
      reportUrl: json['report_url'] as String?,
      reportDetails: (json['report_details'] as List<dynamic>?)
          ?.map((e) => ReportDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$KycDataToJson(KycData instance) => <String, dynamic>{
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
