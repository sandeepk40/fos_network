// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_aggregator_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountAggregatorReq _$AccountAggregatorReqFromJson(Map<String, dynamic> json) =>
    AccountAggregatorReq(
      userId: json['userId'] as String,
      customerId: json['customerId'] as String,
          loanApplicationId: json['loanApplicationId'] as String,
          applicationId: json['applicationId'] as String,
          bankName: json['bankName'] as String,
          language: json['language'] as String,
          fipId: json['fipId'] as String,
      institutionId: json['institutionId'] as String,
    );

Map<String, dynamic> _$AccountAggregatorReqToJson(AccountAggregatorReq instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'customerId': instance.customerId,
      'loanApplicationId': instance.loanApplicationId,
      'applicationId': instance.applicationId,
      'bankName': instance.bankName,
      'language': instance.language,
      'fipId': instance.fipId,
      'institutionId': instance.institutionId
    };
