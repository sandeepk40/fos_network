// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_update_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetUpdateReq _$AssetUpdateReqFromJson(Map<String, dynamic> json) =>
    AssetUpdateReq(
      dealerSubvention: (json['dealerSubvention'] as String),
      creditDays: json['creditDays'] as int,
    );

Map<String, dynamic> _$AssetUpdateReqToJson(AssetUpdateReq instance) =>
    <String, dynamic>{
      'dealerSubvention': instance.dealerSubvention,
      'creditDays': instance.creditDays,
    };
