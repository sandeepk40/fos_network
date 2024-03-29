// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileUpdateRequest _$FileUpdateRequestFromJson(Map<String, dynamic> json) =>
    FileUpdateRequest(
      content: json['content'] as String?,
      newDocumentName: json['newDocumentName'] as String?,
    );

Map<String, dynamic> _$FileUpdateRequestToJson(FileUpdateRequest instance) =>
    <String, dynamic>{
      'content': instance.content,
      'newDocumentName': instance.newDocumentName,
    };
