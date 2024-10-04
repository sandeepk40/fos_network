// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broker_payout_details_get_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrokerPayoutDetailsGetResp _$BrokerPayoutDetailsGetRespFromJson(
        Map<String, dynamic> json) =>
    BrokerPayoutDetailsGetResp(
      entityCode: json['entityCode'] as String,
      name: json['name'] as String,
      branchCode: json['branchCode'] as String,
      branchName: json['branchName'] as String,
      payoutType: json['payoutType'] as String,
      payout: json['payout'] as int,
    )
      ..status = json['status'] as String
      ..errorResponse = json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>);

Map<String, dynamic> _$BrokerPayoutDetailsGetRespToJson(
        BrokerPayoutDetailsGetResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'entityCode': instance.entityCode,
      'name': instance.name,
      'branchCode': instance.branchCode,
      'branchName': instance.branchName,
      'payoutType': instance.payoutType,
      'payout': instance.payout,
    };
