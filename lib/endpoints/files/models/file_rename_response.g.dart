// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_rename_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileRenameResponse _$FileRenameResponseFromJson(Map<String, dynamic> json) =>
    FileRenameResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FileRenameResponseToJson(FileRenameResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
