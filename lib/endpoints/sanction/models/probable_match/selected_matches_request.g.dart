// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_matches_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SelectedMatchesRequest _$SelectedMatchesRequestFromJson(
        Map<String, dynamic> json) =>
    SelectedMatchesRequest(
      selectedCustomerMatches:
          (json['selectedCustomerMatches'] as List<dynamic>)
              .map((e) => e as String)
              .toList(),
    );

Map<String, dynamic> _$SelectedMatchesRequestToJson(
        SelectedMatchesRequest instance) =>
    <String, dynamic>{
      'selectedCustomerMatches': instance.selectedCustomerMatches,
    };
