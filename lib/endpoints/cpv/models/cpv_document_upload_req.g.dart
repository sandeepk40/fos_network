// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cpv_document_upload_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CPVDocumentUploadReq _$CPVDocumentUploadReqFromJson(
        Map<String, dynamic> json) =>
    CPVDocumentUploadReq(
      cpvDocuments: (json['cpvDocuments'] as List<dynamic>)
          .map((e) => CpvDocuments.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CPVDocumentUploadReqToJson(
        CPVDocumentUploadReq instance) =>
    <String, dynamic>{
      'cpvDocuments': instance.cpvDocuments,
    };

CpvDocuments _$CpvDocumentsFromJson(Map<String, dynamic> json) => CpvDocuments(
      documentType: json['documentType'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$CpvDocumentsToJson(CpvDocuments instance) =>
    <String, dynamic>{
      'documentType': instance.documentType,
      'name': instance.name,
      'image': instance.image,
    };
