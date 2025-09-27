// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mandatory_docs_upload_status_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MandatoryDocsUploadStatusRes _$MandatoryDocsUploadStatusResFromJson(
        Map<String, dynamic> json) =>
    MandatoryDocsUploadStatusRes(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) =>
              DocumentsUploadedStatus.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MandatoryDocsUploadStatusResToJson(
        MandatoryDocsUploadStatusRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

DocumentsUploadedStatus _$DocumentsUploadedStatusFromJson(
        Map<String, dynamic> json) =>
    DocumentsUploadedStatus(
      customerId: json['customerId'] as String?,
      isAllMandatoryUploaded: json['isAllMandatoryUploaded'] as bool?,
      missingMandatoryDocs: (json['missingMandatoryDocs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isFTUEarnPayDCO: json['isFTUEarnPayDCO'] as bool?,
    );

Map<String, dynamic> _$DocumentsUploadedStatusToJson(
        DocumentsUploadedStatus instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'isAllMandatoryUploaded': instance.isAllMandatoryUploaded,
      'missingMandatoryDocs': instance.missingMandatoryDocs,
      'isFTUEarnPayDCO': instance.isFTUEarnPayDCO,
    };
