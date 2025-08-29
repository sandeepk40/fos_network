// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_download_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentDownloadResponse _$DocumentDownloadResponseFromJson(
        Map<String, dynamic> json) =>
    DocumentDownloadResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : GetUploadedDocumentData.fromJson(
              json['data'] as Map<String, dynamic>),
    )..errorDocResponse = json['errorResponse'] == null
        ? null
        : ErrorResponse.fromJson(json['errorResponse'] as Map<String, dynamic>);

Map<String, dynamic> _$DocumentDownloadResponseToJson(
        DocumentDownloadResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorDocResponse,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

GetUploadedDocumentData _$GetUploadedDocumentDataFromJson(
        Map<String, dynamic> json) =>
    GetUploadedDocumentData(
      name: json['name'] as String,
      extension: json['extension'] as String,
      content: json['content'] as String,
      docImageName: json['docImageName'] as String?,
      docIndex: json['docIndex'] as String?,
    );

Map<String, dynamic> _$GetUploadedDocumentDataToJson(
        GetUploadedDocumentData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'extension': instance.extension,
      'content': instance.content,
      'docIndex': instance.docIndex,
      'docImageName': instance.docImageName,
    };
