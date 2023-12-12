// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_matches_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SelectedMatchesResponse _$SelectedMatchesResponseFromJson(
        Map<String, dynamic> json) =>
    SelectedMatchesResponse(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SelectedMatchesResponseToJson(
        SelectedMatchesResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
