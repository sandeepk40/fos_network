// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_upload_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentUploadRequest _$DocumentUploadRequestFromJson(
        Map<String, dynamic> json) =>
    DocumentUploadRequest(
      document: json['document'] as String,
      key: json['key'] as String,
      docIdentifier: json['docIdentifier'] as String?,
    );

Map<String, dynamic> _$DocumentUploadRequestToJson(
        DocumentUploadRequest instance) =>
    <String, dynamic>{
      'document': instance.document,
      'key': instance.key,
      'docIdentifier': instance.docIdentifier,
    };
