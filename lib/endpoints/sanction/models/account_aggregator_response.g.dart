// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_aggregator_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountAggregatorResponse _$AccountAggregatorResponseFromJson(
        Map<String, dynamic> json) =>
    AccountAggregatorResponse(
      success: json['success'] as bool?,
      transactionId: json['transactionId'] as String?,
      url: json['url'] as String?,
      status: json['status'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountAggregatorResponseToJson(
        AccountAggregatorResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'status': instance.status,
      'transactionId': instance.transactionId,
      'url': instance.url,
      'errorResponse': instance.errorResponse,
    };
