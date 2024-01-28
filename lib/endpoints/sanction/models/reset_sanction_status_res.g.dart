// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_sanction_status_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetSanctionStatusRes _$ResetSanctionStatusResFromJson(
        Map<String, dynamic> json) =>
    ResetSanctionStatusRes(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResetSanctionStatusResToJson(
        ResetSanctionStatusRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
