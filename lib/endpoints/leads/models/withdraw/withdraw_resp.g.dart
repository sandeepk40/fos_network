// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdraw_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawResp _$WithdrawRespFromJson(Map<String, dynamic> json) => WithdrawResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : WithdrawData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WithdrawRespToJson(WithdrawResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

WithdrawData _$WithdrawDataFromJson(Map<String, dynamic> json) => WithdrawData(
      appId: json['appId'] as String?,
    );

Map<String, dynamic> _$WithdrawDataToJson(WithdrawData instance) =>
    <String, dynamic>{
      'appId': instance.appId,
    };
