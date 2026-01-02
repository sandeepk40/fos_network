// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dealer_payout_details_get_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DealerPayoutDetailsGetResp _$DealerPayoutDetailsGetRespFromJson(
        Map<String, dynamic> json) =>
    DealerPayoutDetailsGetResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : PayoutData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DealerPayoutDetailsGetRespToJson(
        DealerPayoutDetailsGetResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

PayoutData _$PayoutDataFromJson(Map<String, dynamic> json) => PayoutData(
      primaryPayout: json['primaryPayout'] == null
          ? null
          : PayoutDetailsData.fromJson(
              json['primaryPayout'] as Map<String, dynamic>),
      secondaryPayout: json['secondaryPayout'] == null
          ? null
          : PayoutDetailsData.fromJson(
              json['secondaryPayout'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PayoutDataToJson(PayoutData instance) =>
    <String, dynamic>{
      'primaryPayout': instance.primaryPayout,
      'secondaryPayout': instance.secondaryPayout,
    };

PayoutDetailsData _$PayoutDetailsDataFromJson(Map<String, dynamic> json) =>
    PayoutDetailsData(
      type: json['type'] as String?,
      name: json['name'] as String?,
      code: json['code'] as String?,
      payoutAmount: (json['payoutAmount'] as num?)?.toInt(),
      ploughBack: (json['ploughBack'] as num?)?.toInt(),
      docId: json['docId'] as String?,
      dmsId: json['dmsId'] as String?,
      gcpId: json['gcpId'] as String?,
      netPayoutPloughBack: (json['netPayoutPloughBack'] as num?)?.toInt(),
      salesmanPayout: (json['salesmanPayout'] as List<dynamic>?)
          ?.map((e) => Salesman.fromJson(e as Map<String, dynamic>))
          .toList(),
      dealerPayout: (json['dealerPayout'] as List<dynamic>?)
          ?.map((e) => DealerPayout.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalPayout: (json['totalPayout'] as num?)?.toInt(),
      netPayout: (json['netPayout'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PayoutDetailsDataToJson(PayoutDetailsData instance) =>
    <String, dynamic>{
      'type': instance.type,
      'name': instance.name,
      'code': instance.code,
      'payoutAmount': instance.payoutAmount,
      'ploughBack': instance.ploughBack,
      'docId': instance.docId,
      'dmsId': instance.dmsId,
      'gcpId': instance.gcpId,
      'netPayoutPloughBack': instance.netPayoutPloughBack,
      'salesmanPayout': instance.salesmanPayout,
      'dealerPayout': instance.dealerPayout,
      'totalPayout': instance.totalPayout,
      'netPayout': instance.netPayout,
    };

DealerPayout _$DealerPayoutFromJson(Map<String, dynamic> json) => DealerPayout(
      dealerCode: json['dealerCode'] as String,
      dealerLocationCode: (json['dealerLocationCode'] as num).toInt(),
      salesmanCappingAmt: json['salesmanCappingAmt'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$DealerPayoutToJson(DealerPayout instance) =>
    <String, dynamic>{
      'dealerCode': instance.dealerCode,
      'dealerLocationCode': instance.dealerLocationCode,
      'salesmanCappingAmt': instance.salesmanCappingAmt,
      'name': instance.name,
    };
