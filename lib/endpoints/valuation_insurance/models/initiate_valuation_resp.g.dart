// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initiate_valuation_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InitiateValuationResponse _$InitiateValuationResponseFromJson(
        Map<String, dynamic> json) =>
    InitiateValuationResponse(
      status: json['status'] as String?,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : InitiateResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InitiateValuationResponseToJson(
        InitiateValuationResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

InitiateResponseData _$InitiateResponseDataFromJson(
        Map<String, dynamic> json) =>
    InitiateResponseData(
      message: json['message'] as String?,
      requestNo: json['requestNo'] as String?,
    );

Map<String, dynamic> _$InitiateResponseDataToJson(
        InitiateResponseData instance) =>
    <String, dynamic>{
      'message': instance.message,
      'requestNo': instance.requestNo,
    };
