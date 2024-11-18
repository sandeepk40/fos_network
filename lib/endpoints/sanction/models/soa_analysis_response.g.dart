// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soa_analysis_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SOAAnalysisResponse _$SOAAnalysisResponseFromJson(Map<String, dynamic> json) =>
    SOAAnalysisResponse(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SOAAnalysisResponseToJson(
        SOAAnalysisResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
