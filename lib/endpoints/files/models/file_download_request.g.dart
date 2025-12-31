// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_download_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileDownloadRequest _$FileDownloadRequestFromJson(Map<String, dynamic> json) =>
    FileDownloadRequest(
      gcpId: json['gcpId'] as String?,
      dmsId: json['dmsId'] as String?,
      documentId: json['documentID'] as String?,
    );

Map<String, dynamic> _$FileDownloadRequestToJson(
        FileDownloadRequest instance) =>
    <String, dynamic>{
      'gcpId': instance.gcpId,
      'dmsId': instance.dmsId,
      'documentID': instance.documentId,
    };
