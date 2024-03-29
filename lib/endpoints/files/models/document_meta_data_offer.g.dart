// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_meta_data_offer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentMetaDataOffer _$DocumentMetaDataOfferFromJson(
        Map<String, dynamic> json) =>
    DocumentMetaDataOffer(
      leadId: json['leadId'] as String?,
      applicationID: json['applicationID'] as String?,
      ucicID: json['ucicID'] as String?,
    );

Map<String, dynamic> _$DocumentMetaDataOfferToJson(
        DocumentMetaDataOffer instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'applicationID': instance.applicationID,
      'ucicID': instance.ucicID,
    };
