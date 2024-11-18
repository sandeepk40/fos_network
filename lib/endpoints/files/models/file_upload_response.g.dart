// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_upload_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileUploadResponse _$FileUploadResponseFromJson(Map<String, dynamic> json) =>
    FileUploadResponse(
      status: json['status'] as String,
      data: json['data'] as String?,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      isDeferralsDeviationsPresent:
          json['isDeferralsDeviationsPresent'] as bool?,
    );

Map<String, dynamic> _$FileUploadResponseToJson(FileUploadResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
      'isDeferralsDeviationsPresent': instance.isDeferralsDeviationsPresent,
    };
