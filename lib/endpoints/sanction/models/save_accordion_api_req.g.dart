// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_accordion_api_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveAccordionCheckReq _$SaveAccordionCheckReqFromJson(
        Map<String, dynamic> json) =>
    SaveAccordionCheckReq(
      customer: (json['customer'] as List<dynamic>)
          .map((e) => Customer.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SaveAccordionCheckReqToJson(
        SaveAccordionCheckReq instance) =>
    <String, dynamic>{
      'customer': instance.customer.map((e) => e.toJson()).toList(),
    };

Customer _$CustomerFromJson(Map<String, dynamic> json) => Customer(
      customerId: json['customerId'] as String,
      customerType: json['customerType'] as String,
      accordions: (json['accordions'] as List<dynamic>)
          .map((e) => Accordion.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CustomerToJson(Customer instance) => <String, dynamic>{
      'customerId': instance.customerId,
      'customerType': instance.customerType,
      'accordions': instance.accordions.map((e) => e.toJson()).toList(),
    };

Accordion _$AccordionFromJson(Map<String, dynamic> json) => Accordion(
      jsonKey: json['jsonKey'] as String,
      accordionCompleted: json['accordionCompleted'] as bool,
    );

Map<String, dynamic> _$AccordionToJson(Accordion instance) => <String, dynamic>{
      'jsonKey': instance.jsonKey,
      'accordionCompleted': instance.accordionCompleted,
    };
