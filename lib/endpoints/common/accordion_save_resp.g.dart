// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accordion_save_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccordionSaveResp _$AccordionSaveRespFromJson(Map<String, dynamic> json) =>
    AccordionSaveResp(
      status: json['status'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccordionSaveRespToJson(AccordionSaveResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
