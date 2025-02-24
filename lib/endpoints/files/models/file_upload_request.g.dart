// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_upload_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileUploadRequest _$FileUploadRequestFromJson(Map<String, dynamic> json) =>
    FileUploadRequest(
      content: json['content'] as String,
      documentName: json['documentName'] as String,
      documentReference: json['documentReference'] as String?,
      customerUUId: json['customerUUId'] as String?,
      applicationId: json['applicationId'] as String?,
      leadId: json['leadId'] as String?,
      applicantId: json['applicantId'] as String?,
      isDigital: json['isDigital'] as bool?,
    );

Map<String, dynamic> _$FileUploadRequestToJson(FileUploadRequest instance) =>
    <String, dynamic>{
      'content': instance.content,
      'documentName': instance.documentName,
      'documentReference': instance.documentReference,
      'customerUUId': instance.customerUUId,
      'applicationId': instance.applicationId,
      'leadId': instance.leadId,
      'applicantId': instance.applicantId,
      'isDigital': instance.isDigital,
    };
