// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_upload_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentUploadResponse _$DocumentUploadResponseFromJson(
        Map<String, dynamic> json) =>
    DocumentUploadResponse(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DocumentUploadResponseToJson(
        DocumentUploadResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      documentId: json['documentId'] as String,
      key: json['key'] as String,
      docIdentifier: json['docIdentifier'] as String?,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'documentId': instance.documentId,
      'key': instance.key,
      'docIdentifier': instance.docIdentifier,
    };
