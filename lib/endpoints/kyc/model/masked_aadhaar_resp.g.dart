// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'masked_aadhaar_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MaskedAadhaarResp _$MaskedAadhaarRespFromJson(Map<String, dynamic> json) =>
    MaskedAadhaarResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : MaskedAadhaarData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MaskedAadhaarRespToJson(MaskedAadhaarResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

MaskedAadhaarData _$MaskedAadhaarDataFromJson(Map<String, dynamic> json) =>
    MaskedAadhaarData(
      maskedDocUrl: json['maskedDocUrl'] as String,
    );

Map<String, dynamic> _$MaskedAadhaarDataToJson(MaskedAadhaarData instance) =>
    <String, dynamic>{
      'maskedDocUrl': instance.maskedDocUrl,
    };
