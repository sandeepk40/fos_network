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
      name: json['name'] as String,
      extension: json['extension'] as String,
      content: json['content'] as String,
      docChecklistId: json['docChecklistId'] as String,
      docId: json['docId'] as String,
      docImageName: json['docImageName'] as String,
      category: json['category'] as String?,
      subCategory: json['subCategory'] as String?,
      isEligibleForDeferral: json['isEligibleForDeferral'] as bool?,
    );

Map<String, dynamic> _$GetUploadedDocumentsDataToJson(
        GetUploadedDocumentsData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'extension': instance.extension,
      'content': instance.content,
      'docId': instance.docId,
      'docChecklistId': instance.docChecklistId,
      'docImageName': instance.docImageName,
      'category': instance.category,
      'subCategory': instance.subCategory,
      'isEligibleForDeferral': instance.isEligibleForDeferral,
    };
