// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_defer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentDeferResponse _$DocumentDeferResponseFromJson(
        Map<String, dynamic> json) =>
    DocumentDeferResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DocumentDeferResponseToJson(
        DocumentDeferResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      applicationId: json['applicationId'] as String,
      leadId: json['leadId'] as String,
      customerUUID: json['customerUUID'] as String,
      deferredDocuments: (json['deferredDocuments'] as List<dynamic>)
          .map((e) =>
              DeferredDocumentsResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      deviationDocuments: (json['deviationDocuments'] as List<dynamic>)
          .map((e) =>
              DeviationDocumentsResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'applicationId': instance.applicationId,
      'leadId': instance.leadId,
      'customerUUID': instance.customerUUID,
      'deferredDocuments': instance.deferredDocuments,
      'deviationDocuments': instance.deviationDocuments,
    };

DeferredDocumentsResponse _$DeferredDocumentsResponseFromJson(
        Map<String, dynamic> json) =>
    DeferredDocumentsResponse(
      deferralTillDate: json['deferralTillDate'] as String?,
      docReferenceId: json['docReferenceId'] as String,
      reason: json['reason'] as String?,
      comments: json['comments'] as String,
      approval: json['approval'] as String?,
    );

Map<String, dynamic> _$DeferredDocumentsResponseToJson(
        DeferredDocumentsResponse instance) =>
    <String, dynamic>{
      'deferralTillDate': instance.deferralTillDate,
      'docReferenceId': instance.docReferenceId,
      'reason': instance.reason,
      'comments': instance.comments,
      'approval': instance.approval,
    };

DeviationDocumentsResponse _$DeviationDocumentsResponseFromJson(
        Map<String, dynamic> json) =>
    DeviationDocumentsResponse(
      docReferenceId: json['docReferenceId'] as String,
      reason: json['reason'] as String?,
      comments: json['comments'] as String,
      approval: json['approval'] as String?,
    );

Map<String, dynamic> _$DeviationDocumentsResponseToJson(
        DeviationDocumentsResponse instance) =>
    <String, dynamic>{
      'docReferenceId': instance.docReferenceId,
      'reason': instance.reason,
      'comments': instance.comments,
      'approval': instance.approval,
    };
