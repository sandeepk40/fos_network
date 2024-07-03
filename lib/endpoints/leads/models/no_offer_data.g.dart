// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'no_offer_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoOfferData _$NoOfferDataFromJson(Map<String, dynamic> json) => NoOfferData(
      maxAvailAmount: json['maxAvailAmount'] as String?,
      noOfferDocList: (json['noOfferDocList'] as List<dynamic>?)
              ?.map((e) => NoOfferDocument.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$NoOfferDataToJson(NoOfferData instance) =>
    <String, dynamic>{
      'maxAvailAmount': instance.maxAvailAmount,
      'noOfferDocList': instance.noOfferDocList,
    };

NoOfferDocument _$NoOfferDocumentFromJson(Map<String, dynamic> json) =>
    NoOfferDocument(
      json['refId'] as String?,
      json['docName'] as String?,
      json['period'] as String?,
      json['status'] as String?,
      json['isMandatory'] as bool?,
      json['name'] as String?,
      json['customerId'] as String?,
      json['customerType'] as String?,
    );

Map<String, dynamic> _$NoOfferDocumentToJson(NoOfferDocument instance) =>
    <String, dynamic>{
      'refId': instance.refId,
      'docName': instance.docName,
      'period': instance.period,
      'status': instance.status,
      'isMandatory': instance.isMandatory,
      'name': instance.name,
      'customerId': instance.customerId,
      'customerType': instance.customerType,
    };
