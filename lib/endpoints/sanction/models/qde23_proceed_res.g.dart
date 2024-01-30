// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qde23_proceed_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Qde23ProceedRes _$Qde23ProceedResFromJson(Map<String, dynamic> json) =>
    Qde23ProceedRes(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$Qde23ProceedResToJson(Qde23ProceedRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
