// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ocr_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OCRReq _$OCRReqFromJson(Map<String, dynamic> json) => OCRReq(
      kycType: json['type'] as String,
      image: json['data'] as String,
    );

Map<String, dynamic> _$OCRReqToJson(OCRReq instance) => <String, dynamic>{
      'type': instance.kycType,
      'data': instance.image,
    };
