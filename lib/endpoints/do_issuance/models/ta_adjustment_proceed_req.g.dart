// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ta_adjustment_proceed_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaAdjustmentProceedReq _$TaAdjustmentProceedReqFromJson(
        Map<String, dynamic> json) =>
    TaAdjustmentProceedReq()
      ..vertical = json['vertical'] as String?
      ..disbursementType = json['disbursementType'] as String?
      ..disbursementTo = json['disbursementTo'] as String?
      ..deviationLvl = json['deviationLvl'] as String?
      ..deviationRemark = json['deviationRemark'] as String?
      ..holdDisbursement = json['holdDisbursement'] as String?
      ..holdType = json['holdType'] as String?
      ..holdValue = json['holdValue'] as String?
      ..docUploadId = json['docUploadId'] as String?
      ..assetInspectionStatus = json['assetInspectionStatus'] as String?
      ..accountDetails = json['accountDetails'] == null
          ? null
          : AccountDetailsReq.fromJson(
              json['accountDetails'] as Map<String, dynamic>);

Map<String, dynamic> _$TaAdjustmentProceedReqToJson(
        TaAdjustmentProceedReq instance) =>
    <String, dynamic>{
      'vertical': instance.vertical,
      'disbursementType': instance.disbursementType,
      'disbursementTo': instance.disbursementTo,
      'deviationLvl': instance.deviationLvl,
      'deviationRemark': instance.deviationRemark,
      'holdDisbursement': instance.holdDisbursement,
      'holdType': instance.holdType,
      'holdValue': instance.holdValue,
      'docUploadId': instance.docUploadId,
      'assetInspectionStatus': instance.assetInspectionStatus,
      'accountDetails': instance.accountDetails,
    };

AccountDetailsReq _$AccountDetailsReqFromJson(Map<String, dynamic> json) =>
    AccountDetailsReq()
      ..ifscCode = json['ifscCode'] as String?
      ..accountNumber = json['accountNumber'] as String?
      ..accountHolderName = json['accountHolderName'] as String?
      ..accountType = json['accountType'] as String?;

Map<String, dynamic> _$AccountDetailsReqToJson(AccountDetailsReq instance) =>
    <String, dynamic>{
      'ifscCode': instance.ifscCode,
      'accountNumber': instance.accountNumber,
      'accountHolderName': instance.accountHolderName,
      'accountType': instance.accountType,
    };
