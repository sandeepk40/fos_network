// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_upload_offer_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentUploadOfferRequest _$DocumentUploadOfferRequestFromJson(
        Map<String, dynamic> json) =>
    DocumentUploadOfferRequest(
      document: json['document'] as String,
      key: json['key'] as String,
      docIdentifier: json['docIdentifier'] as String?,
      docRefId: json['docRefId'] as String?,
      docMetaData: json['docMetaData'] == null
          ? null
          : DocumentMetaDataOffer.fromJson(
              json['docMetaData'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DocumentUploadOfferRequestToJson(
        DocumentUploadOfferRequest instance) =>
    <String, dynamic>{
      'document': instance.document,
      'key': instance.key,
      'docIdentifier': instance.docIdentifier,
      'docRefId': instance.docRefId,
      'docMetaData': instance.docMetaData,
    };
