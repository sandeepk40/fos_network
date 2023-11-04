// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accordion_save_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccordionSaveResp _$AccordionSaveRespFromJson(Map<String, dynamic> json) =>
    AccordionSaveResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccordionSaveRespToJson(AccordionSaveResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
