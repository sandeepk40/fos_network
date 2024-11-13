// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_accordion_check_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetAccordionCheckResModel _$ResetAccordionCheckResModelFromJson(
        Map<String, dynamic> json) =>
    ResetAccordionCheckResModel(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResetAccordionCheckResModelToJson(
        ResetAccordionCheckResModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
