// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_upload_proceed_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentUploadProceedRequest _$DocumentUploadProceedRequestFromJson(
        Map<String, dynamic> json) =>
    DocumentUploadProceedRequest(
      applicationId: json['applicationId'] as String,
      leadId: json['leadId'] as String,
      customerUUID: json['customerUUID'] as String,
      renamedDocuments: (json['renamedDocuments'] as List<dynamic>)
          .map(
              (e) => RenameDocumentsRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      deletedDocuments: (json['deletedDocuments'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$DocumentUploadProceedRequestToJson(
        DocumentUploadProceedRequest instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'leadId': instance.leadId,
      'customerUUID': instance.customerUUID,
      'renamedDocuments': instance.renamedDocuments,
      'deletedDocuments': instance.deletedDocuments,
    };

RenameDocumentsRequest _$RenameDocumentsRequestFromJson(
        Map<String, dynamic> json) =>
    RenameDocumentsRequest(
      docId: json['docId'] as String,
      documentName: json['documentName'] as String,
    );

Map<String, dynamic> _$RenameDocumentsRequestToJson(
        RenameDocumentsRequest instance) =>
    <String, dynamic>{
      'docId': instance.docId,
      'documentName': instance.documentName,
    };
