// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ckyc_document_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CKYCDocumentsResp _$CKYCDocumentsRespFromJson(Map<String, dynamic> json) =>
    CKYCDocumentsResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : CKYCDocumentData.fromJson(json['data'] as Map<String, dynamic>),
    )..errorResponse = json['errorMessages'] == null
        ? null
        : ErrorResponse.fromJson(json['errorMessages'] as Map<String, dynamic>);

Map<String, dynamic> _$CKYCDocumentsRespToJson(CKYCDocumentsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

CKYCDocumentData _$CKYCDocumentDataFromJson(Map<String, dynamic> json) =>
    CKYCDocumentData(
      name: json['name'] as String?,
      content: json['content'] as String?,
      docId: json['docId'] as String?,
      docImageName: json['docImageName'] as String?,
      docReferenceId: json['docReferenceId'] as String?,
      extension: json['extension'] as String?,
    );

Map<String, dynamic> _$CKYCDocumentDataToJson(CKYCDocumentData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'extension': instance.extension,
      'content': instance.content,
      'docId': instance.docId,
      'docImageName': instance.docImageName,
      'docReferenceId': instance.docReferenceId,
    };
