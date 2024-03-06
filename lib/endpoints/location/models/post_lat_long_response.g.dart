// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_lat_long_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostLatLongResponse _$PostLatLongResponseFromJson(Map<String, dynamic> json) =>
    PostLatLongResponse(
      status: json['status'] as String,
      data: json['data'] as String?,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PostLatLongResponseToJson(
        PostLatLongResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
