// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dmsdocumentresponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DmsDocumentResponse _$DmsDocumentResponseFromJson(Map<String, dynamic> json) =>
    DmsDocumentResponse(
      ngoGetDocumentBdoResponse: json['NGOGetDocumentBDOResponse'] == null
          ? null
          : NgoGetDocumentBdoResponse.fromJson(
              json['NGOGetDocumentBDOResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DmsDocumentResponseToJson(
        DmsDocumentResponse instance) =>
    <String, dynamic>{
      'NGOGetDocumentBDOResponse': instance.ngoGetDocumentBdoResponse,
    };

NgoGetDocumentBdoResponse _$NgoGetDocumentBdoResponseFromJson(
        Map<String, dynamic> json) =>
    NgoGetDocumentBdoResponse(
      createdByAppName: json['createdByAppName'] as String?,
      docContent: json['docContent'] as String?,
      documentName: json['documentName'] as String?,
      documentSize: json['documentSize'] as String?,
      documentType: json['documentType'] as String?,
      message: json['message'] as String?,
      statusCode: json['statusCode'] as String?,
    );

Map<String, dynamic> _$NgoGetDocumentBdoResponseToJson(
        NgoGetDocumentBdoResponse instance) =>
    <String, dynamic>{
      'createdByAppName': instance.createdByAppName,
      'docContent': instance.docContent,
      'documentName': instance.documentName,
      'documentSize': instance.documentSize,
      'documentType': instance.documentType,
      'message': instance.message,
      'statusCode': instance.statusCode,
    };
