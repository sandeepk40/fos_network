// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'triangulation_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TriangulationResponse _$TriangulationResponseFromJson(
        Map<String, dynamic> json) =>
    TriangulationResponse(
      status: json['status'] as String,
      triangulationResultData:
          TriangulationResult.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TriangulationResponseToJson(
        TriangulationResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.triangulationResultData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

TriangulationResult _$TriangulationResultFromJson(Map<String, dynamic> json) =>
    TriangulationResult(
      bureauStatus: json['bureauStatus'] as String?,
      hunterStatus: json['hunterStatus'] as String?,
    );

Map<String, dynamic> _$TriangulationResultToJson(
        TriangulationResult instance) =>
    <String, dynamic>{
      'bureauStatus': instance.bureauStatus,
      'hunterStatus': instance.hunterStatus,
    };
