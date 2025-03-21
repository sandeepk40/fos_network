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
      selectedTAAdjustment: json['selectedTAAdjustment'] == null
          ? null
          : SelectedTAAdjustment.fromJson(
              json['selectedTAAdjustment'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TaAdjustmentDataToJson(TaAdjustmentData instance) =>
    <String, dynamic>{
      'taAdjustmentConfig': instance.taAdjustmentConfig,
      'dealer': instance.dealer,
      'oem': instance.oem,
      'applicant': instance.applicant,
      'coApplicant': instance.coApplicant,
      'broker': instance.broker,
      'selectedTAAdjustment': instance.selectedTAAdjustment,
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

SelectedTAAdjustment _$SelectedTAAdjustmentFromJson(
        Map<String, dynamic> json) =>
    SelectedTAAdjustment(
      applicationId: json['applicationId'] as String?,
      disbursementType: json['disbursementType'] as String?,
      disbursementTo: json['disbursementTo'] as String?,
      disbursementToSelected: json['disbursementToSelected'] as String?,
      deviationLvl: json['deviationLvl'] as String?,
      holdDisbursement: json['holdDisbursement'] as String?,
      holdValue: (json['holdValue'] as num?)?.toInt(),
      holdType: json['holdType'] as String?,
      holdRemark: json['holdRemark'] as String?,
          deviationRemark: json['deviationRemark'] as String?,
      assetInspectionStatus: json['assetInspectionStatus'] as String?,
      comment: json['comment'] as String?,
      docUploadId: json['docUploadId'] as String?,
      accountDetails: json['accountDetails'] == null
          ? null
          : AccountDetails.fromJson(
              json['accountDetails'] as Map<String, dynamic>),
      dealer: json['dealer'] == null
          ? null
          : DisbursementToData.fromJson(json['dealer'] as Map<String, dynamic>),
      oem: json['oem'] == null
          ? null
          : DisbursementToData.fromJson(json['oem'] as Map<String, dynamic>),
      applicant: json['applicant'] == null
          ? null
          : DisbursementToData.fromJson(
              json['applicant'] as Map<String, dynamic>),
      coApplicant: json['coApplicant'] == null
          ? null
          : DisbursementToData.fromJson(
              json['coApplicant'] as Map<String, dynamic>),
      broker: json['broker'] == null
          ? null
          : DisbursementToData.fromJson(json['broker'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SelectedTAAdjustmentToJson(
        SelectedTAAdjustment instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'disbursementType': instance.disbursementType,
      'disbursementTo': instance.disbursementTo,
      'disbursementToSelected': instance.disbursementToSelected,
      'deviationLvl': instance.deviationLvl,
      'holdDisbursement': instance.holdDisbursement,
      'holdValue': instance.holdValue,
      'holdType': instance.holdType,
      'holdRemark': instance.holdRemark,
          'deviationRemark': instance.deviationRemark,
      'assetInspectionStatus': instance.assetInspectionStatus,
      'comment': instance.comment,
      'docUploadId': instance.docUploadId,
      'accountDetails': instance.accountDetails,
      'dealer': instance.dealer,
      'oem': instance.oem,
      'applicant': instance.applicant,
      'coApplicant': instance.coApplicant,
      'broker': instance.broker,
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
