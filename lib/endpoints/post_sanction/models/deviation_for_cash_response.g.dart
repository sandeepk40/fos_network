// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deviation_for_cash_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviationForCashResponse _$DeviationForCashResponseFromJson(
        Map<String, dynamic> json) =>
    DeviationForCashResponse(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DeviationForCashResponseToJson(
        DeviationForCashResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
