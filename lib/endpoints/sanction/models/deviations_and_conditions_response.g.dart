// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deviations_and_conditions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviationsAndCondtionsResponse _$DeviationsAndCondtionsResponseFromJson(
        Map<String, dynamic> json) =>
    DeviationsAndCondtionsResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DeviationsAndCondtionsResponseToJson(
        DeviationsAndCondtionsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
