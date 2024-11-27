// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hard_valuation_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HardValuationRequest _$HardValuationRequestFromJson(
        Map<String, dynamic> json) =>
    HardValuationRequest(
      leadId: json['leadId'] as String,
      applicationId: json['applicationId'] as String,
      customerId: json['customerId'] as String,
      applicantId: json['applicantId'] as String,
      customerType: json['customerType'] as String,
    );

Map<String, dynamic> _$HardValuationRequestToJson(
        HardValuationRequest instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'applicationId': instance.applicationId,
      'customerId': instance.customerId,
      'applicantId': instance.applicantId,
      'customerType': instance.customerType,
    };
