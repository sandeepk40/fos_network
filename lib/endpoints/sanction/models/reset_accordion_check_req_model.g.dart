// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_accordion_check_req_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetAccordionCheckReqModel _$ResetAccordionCheckReqModelFromJson(
        Map<String, dynamic> json) =>
    ResetAccordionCheckReqModel(
      applicationNumber: json['applicationNumber'] as String,
      customerState: json['customerState'] as String,
      applicationState: json['applicationState'] as String,
    );

Map<String, dynamic> _$ResetAccordionCheckReqModelToJson(
        ResetAccordionCheckReqModel instance) =>
    <String, dynamic>{
      'applicationNumber': instance.applicationNumber,
      'customerState': instance.customerState,
      'applicationState': instance.applicationState,
    };
