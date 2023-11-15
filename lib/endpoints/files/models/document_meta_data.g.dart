// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_meta_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentMetaData _$DocumentMetaDataFromJson(Map<String, dynamic> json) =>
    DocumentMetaData(
      leadId: json['leadId'] as String?,
      applicationId: json['applicationId'] as String?,
      userId: json['userId'] as String?,
    );

Map<String, dynamic> _$DocumentMetaDataToJson(DocumentMetaData instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'applicationId': instance.applicationId,
      'userId': instance.userId,
    };
