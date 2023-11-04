// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sanction_check_api_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SanctionCheckDetailsReq _$SanctionCheckDetailsReqFromJson(
        Map<String, dynamic> json) =>
    SanctionCheckDetailsReq(
      leadId: json['leadId'] as String,
      applicationId: json['applicationId'] as String,
      customerId: json['customerId'] as String,
      customerType: json['customerType'] as String,
    );

Map<String, dynamic> _$SanctionCheckDetailsReqToJson(
        SanctionCheckDetailsReq instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'applicationId': instance.applicationId,
      'customerId': instance.customerId,
      'customerType': instance.customerType,
    };
