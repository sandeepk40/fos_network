// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_rename_and_delete_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentRenameAndDeleteResponse _$DocumentRenameAndDeleteResponseFromJson(
        Map<String, dynamic> json) =>
    DocumentRenameAndDeleteResponse(
      json['status'] as String,
      json['errorCode'] as String?,
      json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DocumentRenameAndDeleteResponseToJson(
        DocumentRenameAndDeleteResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
