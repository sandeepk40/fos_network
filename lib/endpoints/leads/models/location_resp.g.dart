// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationResp _$LocationRespFromJson(Map<String, dynamic> json) => LocationResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LocationRespToJson(LocationResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
