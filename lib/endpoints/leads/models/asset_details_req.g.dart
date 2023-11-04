// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_details_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetDetailsReq _$AssetDetailsReqFromJson(Map<String, dynamic> json) =>
    AssetDetailsReq(
      assetCode: json['assetCode'] as String,
      assetCost: json['assetCost'] as String,
      assetUsage: json['assetUsage'] as String,
      manufacturingYear: json['manufacturingYear'] as String,
      dealerCode: json['dealerCode'] as String,
      dealerLocation: json['dealerLocation'] as String,
      addOnProducts: (json['addOnProducts'] as List<dynamic>)
          .map((e) => AddOnProducts.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AssetDetailsReqToJson(AssetDetailsReq instance) =>
    <String, dynamic>{
      'assetCode': instance.assetCode,
      'assetCost': instance.assetCost,
      'assetUsage': instance.assetUsage,
      'manufacturingYear': instance.manufacturingYear,
      'dealerCode': instance.dealerCode,
      'dealerLocation': instance.dealerLocation,
      'addOnProducts': instance.addOnProducts,
    };

AddOnProducts _$AddOnProductsFromJson(Map<String, dynamic> json) =>
    AddOnProducts(
      instrumentType: json['instrumentType'] as String,
      instrumentFinanceAmount: json['instrumentFinanceAmount'] as String,
      instrumentCost: json['instrumentCost'] as String,
    );

Map<String, dynamic> _$AddOnProductsToJson(AddOnProducts instance) =>
    <String, dynamic>{
      'instrumentType': instance.instrumentType,
      'instrumentFinanceAmount': instance.instrumentFinanceAmount,
      'instrumentCost': instance.instrumentCost,
    };
