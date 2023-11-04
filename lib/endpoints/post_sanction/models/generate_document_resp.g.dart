// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generate_document_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenerateDocumentResp _$GenerateDocumentRespFromJson(
        Map<String, dynamic> json) =>
    GenerateDocumentResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] as String? ?? "",
    );

Map<String, dynamic> _$GenerateDocumentRespToJson(
        GenerateDocumentResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
