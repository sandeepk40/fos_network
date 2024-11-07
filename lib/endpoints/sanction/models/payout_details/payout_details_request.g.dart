// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payout_details_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayoutDetailsRequest _$PayoutDetailsRequestFromJson(
        Map<String, dynamic> json) =>
    PayoutDetailsRequest(
      dealerPayout: json['dealerPayout'] == null
          ? null
          : DealerPayoutReqModel.fromJson(
              json['dealerPayout'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PayoutDetailsRequestToJson(
        PayoutDetailsRequest instance) =>
    <String, dynamic>{
      'dealerPayout': instance.dealerPayout,
    };

DealerPayoutReqModel _$DealerPayoutReqModelFromJson(
        Map<String, dynamic> json) =>
    DealerPayoutReqModel(
      payoutType: json['payoutType'] as String?,
      payoutSource: json['payoutSource'] as String?,
      name: json['name'] as String?,
      code: json['code'] as String?,
      ploughBack: (json['ploughBack'] as num?)?.toInt(),
      dealerLocationCode: (json['dealerLocationCode'] as num?)?.toInt(),
      salesmanPayout: (json['salesmanPayout'] as List<dynamic>?)
          ?.map(
              (e) => SalesmanPayoutReqModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DealerPayoutReqModelToJson(
        DealerPayoutReqModel instance) =>
    <String, dynamic>{
      'payoutType': instance.payoutType,
      'payoutSource': instance.payoutSource,
      'name': instance.name,
      'code': instance.code,
      'ploughBack': instance.ploughBack,
      'dealerLocationCode': instance.dealerLocationCode,
      'salesmanPayout': instance.salesmanPayout,
    };

SalesmanPayoutReqModel _$SalesmanPayoutReqModelFromJson(
        Map<String, dynamic> json) =>
    SalesmanPayoutReqModel(
      code: json['code'] as String?,
      payoutAmount: (json['payoutAmount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SalesmanPayoutReqModelToJson(
        SalesmanPayoutReqModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'payoutAmount': instance.payoutAmount,
    };
