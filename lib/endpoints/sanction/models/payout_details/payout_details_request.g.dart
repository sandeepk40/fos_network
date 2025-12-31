// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payout_details_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayoutDetailsRequest _$PayoutDetailsRequestFromJson(
        Map<String, dynamic> json) =>
    PayoutDetailsRequest(
      payoutType: json['payoutType'] as String?,
      payoutSource: json['payoutSource'] as String?,
      name: json['name'] as String?,
      code: json['code'] as String?,
      payoutAmount: (json['payoutAmount'] as num?)?.toInt(),
      ploughBack: (json['ploughBack'] as num?)?.toInt(),
      salesmanPayout: (json['salesmanPayout'] as List<dynamic>?)
          ?.map(
              (e) => SalesmanPayoutReqModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      secondaryPayoutDetails: json['secondaryPayout'] == null
          ? null
          : PayoutDetailsRequest.fromJson(
              json['secondaryPayout'] as Map<String, dynamic>),
      docId: json['docId'] as String?,
    );

Map<String, dynamic> _$PayoutDetailsRequestToJson(
        PayoutDetailsRequest instance) =>
    <String, dynamic>{
      'payoutType': instance.payoutType,
      'payoutSource': instance.payoutSource,
      'name': instance.name,
      'code': instance.code,
      'payoutAmount': instance.payoutAmount,
      'ploughBack': instance.ploughBack,
      'salesmanPayout': instance.salesmanPayout,
      'secondaryPayout': instance.secondaryPayoutDetails,
      'docId': instance.docId,
    };

SalesmanPayoutReqModel _$SalesmanPayoutReqModelFromJson(
        Map<String, dynamic> json) =>
    SalesmanPayoutReqModel(
      code: json['code'] as String?,
      name: json['name'] as String?,
      payoutAmount: (json['payoutAmount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SalesmanPayoutReqModelToJson(
        SalesmanPayoutReqModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'payoutAmount': instance.payoutAmount,
    };
