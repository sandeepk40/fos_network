// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_mandate_document_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadMandateDocumentResp _$UploadMandateDocumentRespFromJson(
        Map<String, dynamic> json) =>
    UploadMandateDocumentResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: UploadMandateDocumentData.fromJson(
          json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UploadMandateDocumentRespToJson(
        UploadMandateDocumentResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

UploadMandateDocumentData _$UploadMandateDocumentDataFromJson(
        Map<String, dynamic> json) =>
    UploadMandateDocumentData(
      dmsIdentifier: json['docIdentifier'] as String,
    );

Map<String, dynamic> _$UploadMandateDocumentDataToJson(
        UploadMandateDocumentData instance) =>
    <String, dynamic>{
      'docIdentifier': instance.dmsIdentifier,
    };
