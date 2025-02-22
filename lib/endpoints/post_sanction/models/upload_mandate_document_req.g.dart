// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_mandate_document_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadMandateDocumentReq _$UploadMandateDocumentReqFromJson(
        Map<String, dynamic> json) =>
    UploadMandateDocumentReq(
      applicationId: json['applicationId'] as String,
      content: json['content'] as String,
      documentName: json['documentName'] as String?,
    );

Map<String, dynamic> _$UploadMandateDocumentReqToJson(
        UploadMandateDocumentReq instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'content': instance.content,
      'documentName': instance.documentName,
    };
