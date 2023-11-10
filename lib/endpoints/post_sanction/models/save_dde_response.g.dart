// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_dde_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveDDEResponse _$SaveDDEResponseFromJson(Map<String, dynamic> json) =>
    SaveDDEResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SaveDDEResponseToJson(SaveDDEResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
