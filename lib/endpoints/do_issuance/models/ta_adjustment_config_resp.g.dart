// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ta_adjustment_config_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaAdjustmentConfigResp _$TaAdjustmentConfigRespFromJson(
        Map<String, dynamic> json) =>
    TaAdjustmentConfigResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      taAdjustmentData: json['data'] == null
          ? null
          : TaAdjustmentData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TaAdjustmentConfigRespToJson(
        TaAdjustmentConfigResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.taAdjustmentData,
    };

TaAdjustmentData _$TaAdjustmentDataFromJson(Map<String, dynamic> json) =>
    TaAdjustmentData(
      taAdjustmentConfig: json['taAdjustmentConfig'] == null
          ? null
          : TaAdjustmentConfig.fromJson(
              json['taAdjustmentConfig'] as Map<String, dynamic>),
      dealer: json['dealer'] == null
          ? null
          : DisbursementToData.fromJson(json['dealer'] as Map<String, dynamic>),
      oem: json['oem'] == null
          ? null
          : DisbursementToData.fromJson(json['oem'] as Map<String, dynamic>),
      broker: json['broker'] == null
          ? null
          : DisbursementToData.fromJson(json['broker'] as Map<String, dynamic>),
      coApplicant: json['coApplicant'] == null
          ? null
          : DisbursementToData.fromJson(
              json['coApplicant'] as Map<String, dynamic>),
      applicant: json['applicant'] == null
          ? null
          : DisbursementToData.fromJson(
              json['applicant'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TaAdjustmentDataToJson(TaAdjustmentData instance) =>
    <String, dynamic>{
      'taAdjustmentConfig': instance.taAdjustmentConfig,
      'dealer': instance.dealer,
      'oem': instance.oem,
      'applicant': instance.applicant,
      'coApplicant': instance.coApplicant,
      'broker': instance.broker,
    };

DisbursementToData _$DisbursementToDataFromJson(Map<String, dynamic> json) =>
    DisbursementToData(
      accountDetails: json['accountDetails'] == null
          ? null
          : AccountDetails.fromJson(
              json['accountDetails'] as Map<String, dynamic>),
      deviationLevel: json['deviationLevel'] as String?,
    );

Map<String, dynamic> _$DisbursementToDataToJson(DisbursementToData instance) =>
    <String, dynamic>{
      'accountDetails': instance.accountDetails,
      'deviationLevel': instance.deviationLevel,
    };

TaAdjustmentConfig _$TaAdjustmentConfigFromJson(Map<String, dynamic> json) =>
    TaAdjustmentConfig(
      dealer: json['dealer'] as bool?,
      applicant: json['applicant'] as bool?,
      coApplicant: json['coApplicant'] as bool?,
      oem: json['oem'] as bool?,
      broker: json['broker'] as bool?,
      other: json['other'] as bool?,
      seller: json['seller'] as bool?,
      financier: json['financier'] as bool?,
      assetInspected: json['assetInspected'] as bool?,
      category: json['category'] as String?,
      persona: json['persona'] as String?,
      isTaDealer: json['isTaDealer'] as bool?,
    );

Map<String, dynamic> _$TaAdjustmentConfigToJson(TaAdjustmentConfig instance) =>
    <String, dynamic>{
      'dealer': instance.dealer,
      'applicant': instance.applicant,
      'coApplicant': instance.coApplicant,
      'oem': instance.oem,
      'broker': instance.broker,
      'other': instance.other,
      'financier': instance.financier,
      'seller': instance.seller,
      'assetInspected': instance.assetInspected,
      'category': instance.category,
      'persona': instance.persona,
      'isTaDealer': instance.isTaDealer,
    };

AccountDetails _$AccountDetailsFromJson(Map<String, dynamic> json) =>
    AccountDetails(
      accountType: json['accountType'] as String?,
      accountHolderName: json['accountHolderName'] as String?,
      accountNumber: json['accountNumber'] as String?,
      bankName: json['bankName'] as String?,
      branch: json['branch'] as String?,
      ifscCode: json['ifscCode'] as String?,
    );

Map<String, dynamic> _$AccountDetailsToJson(AccountDetails instance) =>
    <String, dynamic>{
      'ifscCode': instance.ifscCode,
      'bankName': instance.bankName,
      'branch': instance.branch,
      'accountNumber': instance.accountNumber,
      'accountHolderName': instance.accountHolderName,
      'accountType': instance.accountType,
    };
