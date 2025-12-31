// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'external_valuation_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExternalValuationRequest _$ExternalValuationRequestFromJson(
        Map<String, dynamic> json) =>
    ExternalValuationRequest(
      leadId: json['leadId'] as String,
      vendorName: json['vendorName'] as String,
    );

Map<String, dynamic> _$ExternalValuationRequestToJson(
        ExternalValuationRequest instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'vendorName': instance.vendorName,
    };
