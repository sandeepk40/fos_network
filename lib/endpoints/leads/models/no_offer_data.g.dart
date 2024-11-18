// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'no_offer_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoOfferData _$NoOfferDataFromJson(Map<String, dynamic> json) => NoOfferData(
      uniqueId: json['uniqueId'] as String?,
      personaDocList: (json['personaDocuments'] as List<dynamic>?)
              ?.map((e) => PersonaDocuments.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$NoOfferDataToJson(NoOfferData instance) =>
    <String, dynamic>{
      'uniqueId': instance.uniqueId,
      'personaDocuments': instance.personaDocList,
    };

PersonaDocuments _$PersonaDocumentsFromJson(Map<String, dynamic> json) =>
    PersonaDocuments(
      uniqueId: json['uniqueId'] as String?,
      maxAvailAmount: json['maxAvailAmount'] as String?,
      name: json['name'] as String?,
      customerType: json['customerType'] as String?,
      customerId: json['customerId'] as String?,
      noOfferDocList: (json['noOfferDocList'] as List<dynamic>?)
              ?.map((e) => NoOfferDocument.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$PersonaDocumentsToJson(PersonaDocuments instance) =>
    <String, dynamic>{
      'uniqueId': instance.uniqueId,
      'maxAvailAmount': instance.maxAvailAmount,
      'name': instance.name,
      'customerType': instance.customerType,
      'customerId': instance.customerId,
      'noOfferDocList': instance.noOfferDocList,
    };

NoOfferDocument _$NoOfferDocumentFromJson(Map<String, dynamic> json) =>
    NoOfferDocument(
      refId: json['refId'] as String?,
      docName: json['docName'] as String?,
      period: json['period'] as String?,
      status: json['status'] as String?,
      isMandatory: json['isMandatory'] as bool?,
      isChoice: json['isChoice'] as bool?,
      isConditionalMandatory: json['isConditionalMandatory'] as bool?,
    );

Map<String, dynamic> _$NoOfferDocumentToJson(NoOfferDocument instance) =>
    <String, dynamic>{
      'refId': instance.refId,
      'docName': instance.docName,
      'period': instance.period,
      'status': instance.status,
      'isMandatory': instance.isMandatory,
      'isChoice': instance.isChoice,
      'isConditionalMandatory': instance.isConditionalMandatory,
    };
