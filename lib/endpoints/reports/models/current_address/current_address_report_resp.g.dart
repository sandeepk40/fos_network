// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_address_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentAddressProofReportResp _$CurrentAddressProofReportRespFromJson(
        Map<String, dynamic> json) =>
    CurrentAddressProofReportResp(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) =>
              CurrentAddressProofDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CurrentAddressProofReportRespToJson(
        CurrentAddressProofReportResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
