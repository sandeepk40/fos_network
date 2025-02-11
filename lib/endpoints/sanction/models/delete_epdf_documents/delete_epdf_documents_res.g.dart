// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_epdf_documents_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteEpdfDocumentsRes _$DeleteEpdfDocumentsResFromJson(
        Map<String, dynamic> json) =>
    DeleteEpdfDocumentsRes(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DeleteEpdfDocumentsResToJson(
        DeleteEpdfDocumentsRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
