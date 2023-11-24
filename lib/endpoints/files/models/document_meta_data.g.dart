// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_meta_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentMetaData _$DocumentMetaDataFromJson(Map<String, dynamic> json) =>
    DocumentMetaData(
      leadId: json['leadId'] as String?,
      applicationID: json['applicationID'] as String?,
      userId: json['userId'] as String?,
      ucicID: json['ucicID'] as String?,
    );

Map<String, dynamic> _$DocumentMetaDataToJson(DocumentMetaData instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'applicationID': instance.applicationID,
      'userId': instance.userId,
      'ucicID': instance.ucicID,
    };
