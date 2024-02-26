// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_rename_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileRenameRequest _$FileRenameRequestFromJson(Map<String, dynamic> json) =>
    FileRenameRequest(
      content: json['content'] as String?,
      newDocumentName: json['newDocumentName'] as String?,
    );

Map<String, dynamic> _$FileRenameRequestToJson(FileRenameRequest instance) =>
    <String, dynamic>{
      'content': instance.content,
      'newDocumentName': instance.newDocumentName,
    };
