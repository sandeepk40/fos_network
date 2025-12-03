// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biometric_report_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BiometricResponse _$BiometricResponseFromJson(Map<String, dynamic> json) =>
    BiometricResponse(
      status: json['status'] as String,
      biometricReportData: json['data'] == null
          ? null
          : BiometricReportData.fromJson(json['data'] as Map<String, dynamic>),
    )..errorResponse = json['errorResponse'] == null
        ? null
        : ErrorResponse.fromJson(json['errorResponse'] as Map<String, dynamic>);

Map<String, dynamic> _$BiometricResponseToJson(BiometricResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.biometricReportData,
    };

BiometricReportData _$BiometricReportDataFromJson(Map<String, dynamic> json) =>
    BiometricReportData(
      reqStatus: json['req_status'] as String?,
      kycStatus: json['kyc_status'] as String?,
      kycMode: json['kyc_mode'] as String?,
      kycRemarks: json['kyc_remarks'] as String?,
      mobileNumber: json['mobile_number'] as String?,
      applicationId: json['application_id'] as String?,
      customerId: json['customerId'] as String?,
      entityType: json['entity_type'] as String?,
      biomertricKycData: (json['kyc_data'] as List<dynamic>)
          .map((e) => BiometricKycData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BiometricReportDataToJson(
        BiometricReportData instance) =>
    <String, dynamic>{
      'req_status': instance.reqStatus,
      'kyc_status': instance.kycStatus,
      'kyc_mode': instance.kycMode,
      'kyc_remarks': instance.kycRemarks,
      'mobile_number': instance.mobileNumber,
      'application_id': instance.applicationId,
      'customerId': instance.customerId,
      'entity_type': instance.entityType,
      'kyc_data': instance.biomertricKycData,
    };

BiometricKycData _$BiometricKycDataFromJson(Map<String, dynamic> json) =>
    BiometricKycData(
      title: json['title'] as String?,
      reportUrl: json['report_url'] as String?,
      reportDetails: (json['report_details'] as List<dynamic>?)
          ?.map((e) => BioReportDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BiometricKycDataToJson(BiometricKycData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'report_url': instance.reportUrl,
      'report_details': instance.reportDetails,
    };

BioReportDetail _$BioReportDetailFromJson(Map<String, dynamic> json) =>
    BioReportDetail(
      title: json['title'] as String?,
      value: json['value'] as String?,
    );

Map<String, dynamic> _$BioReportDetailToJson(BioReportDetail instance) =>
    <String, dynamic>{
      'title': instance.title,
      'value': instance.value,
    };
