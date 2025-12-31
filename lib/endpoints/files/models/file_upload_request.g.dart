// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_upload_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileUploadRequest _$FileUploadRequestFromJson(Map<String, dynamic> json) =>
    FileUploadRequest(
      content: json['content'] as String?,
      documentName: json['documentName'] as String?,
      isDigital: json['isDigital'] as bool?,
      gcpId: json['gcpId'] as String?,
      gcpUrl: json['gcpUrl'] as String?,
      applicantId: json['applicantId'] as String?,
      applicationId: json['applicationId'] as String?,
      customerUUId: json['customerUUId'] as String?,
      documentReference: json['documentReference'] as String?,
      leadId: json['leadId'] as String?,
      fileExtension: json['extension'] as String?,
    );

Map<String, dynamic> _$FileUploadRequestToJson(FileUploadRequest instance) =>
    <String, dynamic>{
      'content': instance.content,
      'documentName': instance.documentName,
      'isDigital': instance.isDigital,
      'gcpId': instance.gcpId,
      'gcpUrl': instance.gcpUrl,
      'applicantId': instance.applicantId,
      'applicationId': instance.applicationId,
      'customerUUId': instance.customerUUId,
      'documentReference': instance.documentReference,
      'leadId': instance.leadId,
      'extension': instance.fileExtension,
    };
