// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_upload_customer_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentUploadCustomerRequest _$DocumentUploadCustomerRequestFromJson(
        Map<String, dynamic> json) =>
    DocumentUploadCustomerRequest(
      document: json['document'] as String,
      key: json['key'] as String,
      docIdentifier: json['docIdentifier'] as String?,
      docRefId: json['docRefId'] as String?,
      docMetaData: json['docMetaData'] == null
          ? null
          : DocumentMetaDataCustomer.fromJson(
              json['docMetaData'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DocumentUploadCustomerRequestToJson(
        DocumentUploadCustomerRequest instance) =>
    <String, dynamic>{
      'document': instance.document,
      'key': instance.key,
      'docIdentifier': instance.docIdentifier,
      'docRefId': instance.docRefId,
      'docMetaData': instance.docMetaData,
    };
