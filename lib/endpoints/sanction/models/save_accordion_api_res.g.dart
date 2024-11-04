// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_accordion_api_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveAccordionStatusRes _$SaveAccordionStatusResFromJson(
        Map<String, dynamic> json) =>
    SaveAccordionStatusRes(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SaveAccordionStatusResToJson(
        SaveAccordionStatusRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
