// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'itrSubmissionResponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItrSubmissionResponse _$ItrSubmissionResponseFromJson(
        Map<String, dynamic> json) =>
    ItrSubmissionResponse(
      success: json['success'] as bool?,
      transactionId: json['transactionId'] as String?,
      url: json['url'] as String?,
      status: json['status'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ItrSubmissionResponseToJson(
        ItrSubmissionResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'status': instance.status,
      'transactionId': instance.transactionId,
      'url': instance.url,
      'errorResponse': instance.errorResponse,
    };
