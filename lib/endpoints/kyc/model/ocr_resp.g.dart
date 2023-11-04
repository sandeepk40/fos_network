// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ocr_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OCRResp _$OCRRespFromJson(Map<String, dynamic> json) => OCRResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: OCRData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OCRRespToJson(OCRResp instance) => <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

OCRData _$OCRDataFromJson(Map<String, dynamic> json) => OCRData(
      documentNumber: json['documentNumber'] as String,
      expiry: json['expiry'] as String? ?? "",
      dob: json['dob'] as String? ?? "",
    );

Map<String, dynamic> _$OCRDataToJson(OCRData instance) => <String, dynamic>{
      'documentNumber': instance.documentNumber,
      'expiry': instance.expiry,
      'dob': instance.dob,
    };
