// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_upload_proceed_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentUploadProceedResponse _$DocumentUploadProceedResponseFromJson(
        Map<String, dynamic> json) =>
    DocumentUploadProceedResponse(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : DocumentUploadProceedData.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DocumentUploadProceedResponseToJson(
        DocumentUploadProceedResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

DocumentUploadProceedData _$DocumentUploadProceedDataFromJson(
        Map<String, dynamic> json) =>
    DocumentUploadProceedData(
      isDeferralsDeviationsPresent:
          json['isDeferralsDeviationsPresent'] as bool?,
      deferralsDeviationsPresent: json['deferralsDeviationsPresent'] as bool?,
    );

Map<String, dynamic> _$DocumentUploadProceedDataToJson(
        DocumentUploadProceedData instance) =>
    <String, dynamic>{
      'isDeferralsDeviationsPresent': instance.isDeferralsDeviationsPresent,
      'deferralsDeviationsPresent': instance.deferralsDeviationsPresent,
    };
