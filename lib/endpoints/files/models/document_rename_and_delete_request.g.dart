// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_rename_and_delete_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentRenameAndDeleteRequest _$DocumentRenameAndDeleteRequestFromJson(
        Map<String, dynamic> json) =>
    DocumentRenameAndDeleteRequest(
      renamedDocuments: (json['renamedDocuments'] as List<dynamic>?)
          ?.map(
              (e) => RenameDocumentsRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      deletedDocuments: (json['deletedDocuments'] as List<dynamic>?)
          ?.map(
              (e) => DocumentDeleteRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DocumentRenameAndDeleteRequestToJson(
        DocumentRenameAndDeleteRequest instance) =>
    <String, dynamic>{
      'renamedDocuments': instance.renamedDocuments,
      'deletedDocuments': instance.deletedDocuments,
    };
