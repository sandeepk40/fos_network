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
      warningMessages: json['warningMessages'] == null
          ? null
          : WarningMessages.fromJson(
              json['warningMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResetSanctionStatusResToJson(
        ResetSanctionStatusRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'warningMessages': instance.warningMessages,
    };

WarningMessages _$WarningMessagesFromJson(Map<String, dynamic> json) =>
    WarningMessages(
      code: json['code'] as String,
      messages:
          (json['messages'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$WarningMessagesToJson(WarningMessages instance) =>
    <String, dynamic>{
      'code': instance.code,
      'messages': instance.messages,
    };
