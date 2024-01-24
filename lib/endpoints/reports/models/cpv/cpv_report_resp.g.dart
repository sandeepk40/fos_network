// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cpv_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CPVReportResp _$CPVReportRespFromJson(Map<String, dynamic> json) =>
    CPVReportResp(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CPVDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CPVReportRespToJson(CPVReportResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
