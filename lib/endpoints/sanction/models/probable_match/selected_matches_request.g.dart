// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_matches_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SelectedMatchesRequest _$SelectedMatchesRequestFromJson(
        Map<String, dynamic> json) =>
    SelectedMatchesRequest(
      applicationId: json['applicationId'] as String,
      customerId: json['customerId'] as String,
      posidexRequest: PosidexRequest.fromJson(
          json['posidexRequest'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SelectedMatchesRequestToJson(
        SelectedMatchesRequest instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'customerId': instance.customerId,
      'posidexRequest': instance.posidexRequest.toJson(),
    };

PosidexRequest _$PosidexRequestFromJson(Map<String, dynamic> json) =>
    PosidexRequest(
      selectedCustomerMatches:
          (json['selectedCustomerMatches'] as List<dynamic>)
              .map((e) => e as String)
              .toList(),
      comment: json['comment'] as String,
      matchType: json['matchType'] as String,
    );

Map<String, dynamic> _$PosidexRequestToJson(PosidexRequest instance) =>
    <String, dynamic>{
      'selectedCustomerMatches': instance.selectedCustomerMatches,
      'comment': instance.comment,
      'matchType': instance.matchType,
    };
