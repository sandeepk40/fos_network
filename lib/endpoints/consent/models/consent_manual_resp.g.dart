// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consent_manual_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsentManualResp _$ConsentManualRespFromJson(Map<String, dynamic> json) =>
    ConsentManualResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: ResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConsentManualRespToJson(ConsentManualResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

ResponseData _$ResponseDataFromJson(Map<String, dynamic> json) => ResponseData(
      title: json['title'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$ResponseDataToJson(ResponseData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
    };
