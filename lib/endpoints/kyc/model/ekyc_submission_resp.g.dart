// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ekyc_submission_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EkycSubmissionResp _$EkycSubmissionRespFromJson(Map<String, dynamic> json) =>
    EkycSubmissionResp(
      status: json['status'] as String?,
      data: EkycSubmissionResp._parseData(json['data']),
      message: json['message'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EkycSubmissionRespToJson(EkycSubmissionResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'message': instance.message,
      'errorResponse': instance.errorResponse,
    };

EkycSubmissionData _$EkycSubmissionDataFromJson(Map<String, dynamic> json) =>
    EkycSubmissionData(
      transactionId: json['transactionId'] as String?,
      kycStatus: json['kycStatus'] as String?,
      submissionId: json['submissionId'] as String?,
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$EkycSubmissionDataToJson(EkycSubmissionData instance) =>
    <String, dynamic>{
      'transactionId': instance.transactionId,
      'kycStatus': instance.kycStatus,
      'submissionId': instance.submissionId,
      'success': instance.success,
    };
