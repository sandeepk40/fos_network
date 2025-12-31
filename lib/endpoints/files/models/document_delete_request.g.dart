// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_delete_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentDeleteRequest _$DocumentDeleteRequestFromJson(
        Map<String, dynamic> json) =>
    DocumentDeleteRequest(
      documentId: json['documentId'] as String?,
      gcpId: json['gcpId'] as String?,
    );

Map<String, dynamic> _$DocumentDeleteRequestToJson(
        DocumentDeleteRequest instance) =>
    <String, dynamic>{
      'documentId': instance.documentId,
      'gcpId': instance.gcpId,
    };
