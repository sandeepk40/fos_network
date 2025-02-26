// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broker_payout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrokerPayoutModel _$BrokerPayoutModelFromJson(Map<String, dynamic> json) =>
    BrokerPayoutModel(
      entityCode: json['entityCode'] as String,
      name: json['name'] as String,
      branchCode: json['branchCode'] as String,
      branchName: json['branchName'] as String,
      payoutType: json['payoutType'] as String? ?? '',
      payout: (json['payout'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$BrokerPayoutModelToJson(BrokerPayoutModel instance) =>
    <String, dynamic>{
      'entityCode': instance.entityCode,
      'name': instance.name,
      'branchCode': instance.branchCode,
      'branchName': instance.branchName,
      'payoutType': instance.payoutType,
      'payout': instance.payout,
    };
