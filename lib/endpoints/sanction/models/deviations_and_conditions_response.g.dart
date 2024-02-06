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
    )..data = json['data'] == null
        ? null
        : DeviationsAndCondtionsData.fromJson(
            json['data'] as Map<String, dynamic>);

Map<String, dynamic> _$DeviationsAndCondtionsResponseToJson(
        DeviationsAndCondtionsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

DeviationsAndCondtionsData _$DeviationsAndCondtionsDataFromJson(
        Map<String, dynamic> json) =>
    DeviationsAndCondtionsData(
      needsUnderwriterApproval: json['needsUnderwriterApproval'] as bool,
    );

Map<String, dynamic> _$DeviationsAndCondtionsDataToJson(
        DeviationsAndCondtionsData instance) =>
    <String, dynamic>{
      'needsUnderwriterApproval': instance.needsUnderwriterApproval,
    };
