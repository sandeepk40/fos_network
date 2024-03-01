// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_request_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeRequestResp _$ChangeRequestRespFromJson(Map<String, dynamic> json) =>
    ChangeRequestResp(
      data: json['data'] == null
          ? null
          : OfferDetailsResp.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChangeRequestRespToJson(ChangeRequestResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

OfferDetailsResp _$OfferDetailsRespFromJson(Map<String, dynamic> json) =>
    OfferDetailsResp(
      offerId: json['offerId'] as String,
      amountSanctioned: (json['amountSanctioned'] as num).toDouble(),
      sanctionAmountMaxCap: (json['sanctionAmountMaxCap'] as num?)?.toDouble(),
      sanctionAmountMinCap: (json['sanctionAmountMinCap'] as num?)?.toDouble(),
      availUpto: (json['availUpto'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      ltv: (json['ltv'] as num).toDouble(),
      tenure: json['tenure'] as int,
      instalment: (json['instalment'] as num).toDouble(),
      processingFee: (json['processingFee'] as num).toDouble(),
      documentationCharges: (json['documentationCharges'] as num).toDouble(),
      stampDutyFee: (json['stampDutyFee'] as num).toDouble(),
      serviceCharges: (json['serviceCharges'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$OfferDetailsRespToJson(OfferDetailsResp instance) =>
    <String, dynamic>{
      'offerId': instance.offerId,
      'amountSanctioned': instance.amountSanctioned,
      'availUpto': instance.availUpto,
      'rate': instance.rate,
      'tenure': instance.tenure,
      'ltv': instance.ltv,
      'instalment': instance.instalment,
      'processingFee': instance.processingFee,
      'documentationCharges': instance.documentationCharges,
      'sanctionAmountMaxCap': instance.sanctionAmountMaxCap,
      'sanctionAmountMinCap': instance.sanctionAmountMinCap,
      'serviceCharges': instance.serviceCharges,
      'stampDutyFee': instance.stampDutyFee,
    };
