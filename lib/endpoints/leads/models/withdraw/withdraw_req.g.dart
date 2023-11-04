// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdraw_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawReq _$WithdrawReqFromJson(Map<String, dynamic> json) => WithdrawReq(
      reason: json['reason'] as String,
      comments: json['comments'] as String,
      changedBusinessUnit: json['changedBusinessUnit'] as String?,
    );

Map<String, dynamic> _$WithdrawReqToJson(WithdrawReq instance) =>
    <String, dynamic>{
      'reason': instance.reason,
      'comments': instance.comments,
      'changedBusinessUnit': instance.changedBusinessUnit,
    };
