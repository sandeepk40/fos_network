// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'read_notification_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReadNotificationResp _$ReadNotificationRespFromJson(
        Map<String, dynamic> json) =>
    ReadNotificationResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReadNotificationRespToJson(
        ReadNotificationResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data();

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{};
