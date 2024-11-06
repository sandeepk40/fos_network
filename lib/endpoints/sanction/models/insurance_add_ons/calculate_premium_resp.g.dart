// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calculate_premium_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CalculatePremiumResp _$CalculatePremiumRespFromJson(
        Map<String, dynamic> json) =>
    CalculatePremiumResp(
      data: json['data'] == null
          ? null
          : CalculatePremiumData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      status: json['status'] as String,
    );

Map<String, dynamic> _$CalculatePremiumRespToJson(
        CalculatePremiumResp instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

CalculatePremiumData _$CalculatePremiumDataFromJson(
        Map<String, dynamic> json) =>
    CalculatePremiumData(
      masResponse: json['masResponse'] == null
          ? null
          : CalculatePremiumDetailsResp.fromJson(
              json['masResponse'] as Map<String, dynamic>),
      mlsResponse: json['mlsResponse'] == null
          ? null
          : CalculatePremiumDetailsResp.fromJson(
              json['mlsResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CalculatePremiumDataToJson(
        CalculatePremiumData instance) =>
    <String, dynamic>{
      'masResponse': instance.masResponse,
      'mlsResponse': instance.mlsResponse,
    };

CalculatePremiumDetailsResp _$CalculatePremiumDetailsRespFromJson(
        Map<String, dynamic> json) =>
    CalculatePremiumDetailsResp(
      premium: (json['premium'] as num?)?.toDouble() ?? 0,
      insuranceCompany: json['insuranceCompany'] as String? ?? '',
      miblProduct: json['miblProduct'] as String? ?? '',
      product: json['product'] as String? ?? '',
      tenureInMonth: (json['tenureInMonth'] as num?)?.toInt() ?? 0,
      customerAge: (json['customerAge'] as num?)?.toInt() ?? 0,
      ihmCode: json['ihmCode'] as String? ?? '',
      glCode: json['glCode'] as String? ?? '',
      nonIhmCode: json['nonIhmCode'] as String? ?? '',
      financeAmount: (json['financeAmount'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$CalculatePremiumDetailsRespToJson(
        CalculatePremiumDetailsResp instance) =>
    <String, dynamic>{
      'premium': instance.premium,
      'insuranceCompany': instance.insuranceCompany,
      'miblProduct': instance.miblProduct,
      'product': instance.product,
      'tenureInMonth': instance.tenureInMonth,
      'customerAge': instance.customerAge,
      'ihmCode': instance.ihmCode,
      'glCode': instance.glCode,
      'nonIhmCode': instance.nonIhmCode,
      'financeAmount': instance.financeAmount,
    };
