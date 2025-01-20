// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broker_payout_details_get_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrokerPayoutDetailsGetResp _$BrokerPayoutDetailsGetRespFromJson(
        Map<String, dynamic> json) =>
    BrokerPayoutDetailsGetResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : BrokerPayoutModel.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BrokerPayoutDetailsGetRespToJson(
        BrokerPayoutDetailsGetResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };
