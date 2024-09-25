// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_accordion_api_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveAccordionCheckReq _$SaveAccordionCheckReqFromJson(
        Map<String, dynamic> json) =>
    SaveAccordionCheckReq(
      applicationId: json['applicationId'] as String,
      customer: Customer.fromJson(json['customer'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SaveAccordionCheckReqToJson(
        SaveAccordionCheckReq instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'customer': instance.customer,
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
      'accordions': instance.accordions,
    };

Accordion _$AccordionFromJson(Map<String, dynamic> json) => Accordion(
      jsonKey: json['jsonKey'] as String,
      completed: json['completed'] as bool,
    );

Map<String, dynamic> _$AccordionToJson(Accordion instance) => <String, dynamic>{
      'jsonKey': instance.jsonKey,
      'completed': instance.completed,
    };
