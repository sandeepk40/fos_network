// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_document_from_url_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUploadedDocumentResp _$GetUploadedDocumentRespFromJson(
        Map<String, dynamic> json) =>
    GetUploadedDocumentResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: GetUploadedDocumentData.fromJson(
          json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetUploadedDocumentRespToJson(
        GetUploadedDocumentResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };
