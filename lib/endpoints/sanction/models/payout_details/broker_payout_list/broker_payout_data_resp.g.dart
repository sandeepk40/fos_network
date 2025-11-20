// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broker_payout_data_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrokerPayoutDataResp _$BrokerPayoutDataRespFromJson(
        Map<String, dynamic> json) =>
    BrokerPayoutDataResp(
      status: json['status'] as String,
      brokers: (json['data'] as List<dynamic>?)
          ?.map((e) => BrokerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BrokerPayoutDataRespToJson(
        BrokerPayoutDataResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.brokers,
    };
