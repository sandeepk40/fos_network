// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_get_resq.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentGetResp _$DocumentGetRespFromJson(Map<String, dynamic> json) =>
    DocumentGetResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: DocumentGetData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DocumentGetRespToJson(DocumentGetResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

DocumentGetData _$DocumentGetDataFromJson(Map<String, dynamic> json) =>
    DocumentGetData(
      name: json['name'] as String,
      extension: json['extension'] as String,
      content: json['content'] as String,
    );

Map<String, dynamic> _$DocumentGetDataToJson(DocumentGetData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'extension': instance.extension,
      'content': instance.content,
    };
