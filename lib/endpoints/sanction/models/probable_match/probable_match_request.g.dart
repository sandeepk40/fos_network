// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'probable_match_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProbableMatchRequest _$ProbableMatchRequestFromJson(
        Map<String, dynamic> json) =>
    ProbableMatchRequest(
      leadId: json['leadId'] as String,
      applicationId: json['applicationId'] as String,
      customerId: json['customerId'] as String,
      customerType: json['customerType'] as String,
    );

Map<String, dynamic> _$ProbableMatchRequestToJson(
        ProbableMatchRequest instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'applicationId': instance.applicationId,
      'customerId': instance.customerId,
      'customerType': instance.customerType,
    };
