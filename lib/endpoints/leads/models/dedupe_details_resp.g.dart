// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dedupe_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DedupeDetailsResp _$DedupeDetailsRespFromJson(Map<String, dynamic> json) =>
    DedupeDetailsResp(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ProbableMatch.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DedupeDetailsRespToJson(DedupeDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

DedupeDetailsRespForACustomer _$DedupeDetailsRespForACustomerFromJson(
        Map<String, dynamic> json) =>
    DedupeDetailsRespForACustomer(
      data: json['data'] == null
          ? null
          : ProbableMatch.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DedupeDetailsRespForACustomerToJson(
        DedupeDetailsRespForACustomer instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
