// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_checklist_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentCheckListResponse _$DocumentCheckListResponseFromJson(
        Map<String, dynamic> json) =>
    DocumentCheckListResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              GetUploadedDocumentsData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DocumentCheckListResponseToJson(
        DocumentCheckListResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

GetUploadedDocumentsData _$GetUploadedDocumentsDataFromJson(
        Map<String, dynamic> json) =>
    GetUploadedDocumentsData(
      docReferenceId: json['docReferenceId'] as String,
      documentId: json['docId'] as String?,
      dmsId: json['dmsId'] as String?,
      gcpId: json['gcpId'] as String?,
      docImageName: json['docImageName'] as String?,
      extension: json['extension'] as String?,
      isCPCSendBack: json['isCPCSendBack'] as bool?,
      isManualSign: json['isManualSign'] as bool?,
      isDigitallyVerified: json['isDigitallyVerified'] as bool?,
    )..content = json['content'] as String?;

Map<String, dynamic> _$GetUploadedDocumentsDataToJson(
        GetUploadedDocumentsData instance) =>
    <String, dynamic>{
      'content': instance.content,
      'docReferenceId': instance.docReferenceId,
      'docImageName': instance.docImageName,
      'extension': instance.extension,
      'docId': instance.documentId,
      'dmsId': instance.dmsId,
      'gcpId': instance.gcpId,
      'isCPCSendBack': instance.isCPCSendBack,
      'isManualSign': instance.isManualSign,
      'isDigitallyVerified': instance.isDigitallyVerified,
    };
