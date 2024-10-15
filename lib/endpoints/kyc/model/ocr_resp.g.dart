// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ocr_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OCRResp _$OCRRespFromJson(Map<String, dynamic> json) => OCRResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : OCRData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OCRRespToJson(OCRResp instance) => <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

OCRData _$OCRDataFromJson(Map<String, dynamic> json) => OCRData(
      documentNumber: json['documentNumber'] as String,
      expiry: json['expiry'] as String? ?? "",
      dob: json['dob'] as String? ?? "",
      fileNumber: json['fileNumber'] as String? ?? "",
      nameOnCard: json['nameOnCard'] as String? ?? "",
      documentType: json['documentType'] as String? ?? "",
      fatherName: json['fatherName'] as String? ?? "",
      address: json['address'] as String? ?? "",
    );

Map<String, dynamic> _$OCRDataToJson(OCRData instance) => <String, dynamic>{
      'documentNumber': instance.documentNumber,
      'expiry': instance.expiry,
      'dob': instance.dob,
      'fileNumber': instance.fileNumber,
      'nameOnCard': instance.nameOnCard,
      'documentType': instance.documentType,
      'fatherName': instance.fatherName,
      'address': instance.address,
    };
