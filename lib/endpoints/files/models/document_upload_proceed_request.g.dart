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
      deviationDeferralChangeRequest:
          (json['deviationDeferralChangeRequests'] as List<dynamic>?)
              ?.map((e) => DeviationDeferredChangeRequest.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      deferredDocuments: (json['deferredDocuments'] as List<dynamic>?)
          ?.map((e) =>
              DeferredDocumentsRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      deviationDocuments: (json['deviationDocuments'] as List<dynamic>?)
          ?.map((e) =>
              DeviationDocumentsRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      sendToCPC: json['performSync'] as bool? ?? false,
    );

Map<String, dynamic> _$DocumentUploadProceedRequestToJson(
        DocumentUploadProceedRequest instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'leadId': instance.leadId,
      'customerUUID': instance.customerUUID,
      'renamedDocuments': instance.renamedDocuments,
      'deletedDocuments': instance.deletedDocuments,
      'deferredDocuments': instance.deferredDocuments,
      'deviationDocuments': instance.deviationDocuments,
      'deviationDeferralChangeRequests':
          instance.deviationDeferralChangeRequest,
      'performSync': instance.sendToCPC,
    };

DeviationDeferredChangeRequest _$DeviationDeferredChangeRequestFromJson(
        Map<String, dynamic> json) =>
    DeviationDeferredChangeRequest(
      deferralTillDate: json['deferralTillDate'] as String,
      docReferenceId: json['docReferenceId'] as String,
      reason: json['reason'] as String,
      comments: json['comments'] as String,
      approval: json['approval'] as String,
      docType: json['docType'] as String,
    );

Map<String, dynamic> _$DeviationDeferredChangeRequestToJson(
        DeviationDeferredChangeRequest instance) =>
    <String, dynamic>{
      'deferralTillDate': instance.deferralTillDate,
      'docReferenceId': instance.docReferenceId,
      'reason': instance.reason,
      'comments': instance.comments,
      'approval': instance.approval,
      'docType': instance.docType,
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

DeferredDocumentsRequest _$DeferredDocumentsRequestFromJson(
        Map<String, dynamic> json) =>
    DeferredDocumentsRequest(
      deferralTillDate: json['deferralTillDate'] as String,
      docReferenceId: json['docReferenceId'] as String,
      reason: json['reason'] as String,
      comments: json['comments'] as String,
      approval: json['approval'] as String,
      countOfPdcUploaded: (json['countOfPdcsUploaded'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DeferredDocumentsRequestToJson(
        DeferredDocumentsRequest instance) =>
    <String, dynamic>{
      'deferralTillDate': instance.deferralTillDate,
      'docReferenceId': instance.docReferenceId,
      'reason': instance.reason,
      'comments': instance.comments,
      'approval': instance.approval,
      'countOfPdcsUploaded': instance.countOfPdcUploaded,
    };

DeviationDocumentsRequest _$DeviationDocumentsRequestFromJson(
        Map<String, dynamic> json) =>
    DeviationDocumentsRequest(
      docReferenceId: json['docReferenceId'] as String,
      reason: json['reason'] as String,
      comments: json['comments'] as String,
      approval: json['approval'] as String,
      countOfPdcUploaded: (json['countOfPdcsUploaded'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DeviationDocumentsRequestToJson(
        DeviationDocumentsRequest instance) =>
    <String, dynamic>{
      'docReferenceId': instance.docReferenceId,
      'reason': instance.reason,
      'comments': instance.comments,
      'approval': instance.approval,
      'countOfPdcsUploaded': instance.countOfPdcUploaded,
    };
