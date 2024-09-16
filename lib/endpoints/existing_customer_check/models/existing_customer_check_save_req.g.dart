// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'existing_customer_check_save_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExistingCustomerCheckSaveRequest _$ExistingCustomerCheckSaveRequestFromJson(
        Map<String, dynamic> json) =>
    ExistingCustomerCheckSaveRequest(
      json['contractType'] as String?,
      json['searchParameterType'] as String?,
      json['searchParameterValue'] as String?,
      json['leadId'] as String,
      json['persona'] as String,
      json['costomerType'] as String,
      (json['eccCustomerDetails'] as List<dynamic>?)
          ?.map((e) => CustomerDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExistingCustomerCheckSaveRequestToJson(
        ExistingCustomerCheckSaveRequest instance) =>
    <String, dynamic>{
      'contractType': instance.contractType,
      'searchParameterType': instance.searchParameterType,
      'searchParameterValue': instance.searchParameterValue,
      'leadId': instance.leadId,
      'persona': instance.persona,
      'costomerType': instance.costomerType,
      'eccCustomerDetails': instance.eccCustomerDetails,
    };

