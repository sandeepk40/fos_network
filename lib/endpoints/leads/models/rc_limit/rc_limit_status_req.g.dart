// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rc_limit_status_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RCLimitStatusRequest _$RCLimitStatusRequestFromJson(
        Map<String, dynamic> json) =>
    RCLimitStatusRequest(
      dealerCode: json['dealerCode'] as String,
      isVerifiedRCLimit: json['isVerifiedRCLimit'] as bool,
    );

Map<String, dynamic> _$RCLimitStatusRequestToJson(
        RCLimitStatusRequest instance) =>
    <String, dynamic>{
      'dealerCode': instance.dealerCode,
      'isVerifiedRCLimit': instance.isVerifiedRCLimit,
    };
