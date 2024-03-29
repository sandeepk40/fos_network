// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_update_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileUpdateResponse _$FileUpdateResponseFromJson(Map<String, dynamic> json) =>
    FileUpdateResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FileUpdateResponseToJson(FileUpdateResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
