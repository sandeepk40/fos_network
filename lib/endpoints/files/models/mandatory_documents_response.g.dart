// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mandatory_documents_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MandatoryDocumentsResponse _$MandatoryDocumentsResponseFromJson(
        Map<String, dynamic> json) =>
    MandatoryDocumentsResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MandatoryDocument.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MandatoryDocumentsResponseToJson(
        MandatoryDocumentsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

MandatoryDocument _$MandatoryDocumentFromJson(Map<String, dynamic> json) =>
    MandatoryDocument(
      documentRefId: json['docRefId'] as String,
      uploadStatus: json['uploadStatus'] as bool,
    );

Map<String, dynamic> _$MandatoryDocumentToJson(MandatoryDocument instance) =>
    <String, dynamic>{
      'docRefId': instance.documentRefId,
      'uploadStatus': instance.uploadStatus,
    };
