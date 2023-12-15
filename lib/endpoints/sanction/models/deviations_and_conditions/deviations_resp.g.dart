// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deviations_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviationResp _$DeviationRespFromJson(Map<String, dynamic> json) =>
    DeviationResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DeviationsData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DeviationRespToJson(DeviationResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

DeviationsData _$DeviationsDataFromJson(Map<String, dynamic> json) =>
    DeviationsData(
      json['count'] as String,
      json['ruleName'] as String,
      json['deviationCode'] as String,
      json['remarks'] as String,
      json['approvalJustificationDocument'] as String,
    );

Map<String, dynamic> _$DeviationsDataToJson(DeviationsData instance) =>
    <String, dynamic>{
      'count': instance.count,
      'ruleName': instance.ruleName,
      'deviationCode': instance.deviationCode,
      'remarks': instance.remarks,
      'approvalJustificationDocument': instance.approvalJustificationDocument,
    };
