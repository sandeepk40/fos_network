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
      ..disbursementTo = json['disbursementToSelected'] as String?
      ..deviationLvl = json['deviationLvl'] as String?
      ..deviationRemark = json['deviationRemark'] as String?
      ..holdRemark = json['holdRemark'] as String?
      ..beDisbursementRemarks = json['beDisbursementRemarks'] as String?
      ..comment = json['comment'] as String?
      ..holdDisbursement = json['holdDisbursement'] as String?
      ..holdDisbursementAmount = json['holdDisbursementAmount'] as String?
      ..holdDisbursementPercentage =
          json['holdDisbursementPercentage'] as String?
      ..holdType = json['holdType'] as String?
      ..holdValue = (json['holdValue'] as num?)?.toInt()
      ..docUploadId = json['docUploadId'] as String?
      ..assetInspectionStatus = json['assetInspectionStatus'] as String?
      ..pennyDropVerifiedDeclaration =
          json['pennyDropVerifiedDeclaration'] as bool?
      ..bankDetailVerification = json['bankDetailVerification'] as bool?
      ..accountDetails = json['accountDetails'] == null
          ? null
          : AccountDetailsReq.fromJson(
              json['accountDetails'] as Map<String, dynamic>);

Map<String, dynamic> _$TaAdjustmentProceedReqToJson(
        TaAdjustmentProceedReq instance) =>
    <String, dynamic>{
      'vertical': instance.vertical,
      'disbursementType': instance.disbursementType,
      'disbursementToSelected': instance.disbursementTo,
      'deviationLvl': instance.deviationLvl,
      'deviationRemark': instance.deviationRemark,
      'holdRemark': instance.holdRemark,
      'beDisbursementRemarks': instance.beDisbursementRemarks,
      'comment': instance.comment,
      'holdDisbursement': instance.holdDisbursement,
      'holdDisbursementAmount': instance.holdDisbursementAmount,
      'holdDisbursementPercentage': instance.holdDisbursementPercentage,
      'holdType': instance.holdType,
      'holdValue': instance.holdValue,
      'docUploadId': instance.docUploadId,
      'assetInspectionStatus': instance.assetInspectionStatus,
      'pennyDropVerifiedDeclaration': instance.pennyDropVerifiedDeclaration,
      'bankDetailVerification': instance.bankDetailVerification,
      'accountDetails': instance.accountDetails,
    };

AccountDetailsReq _$AccountDetailsReqFromJson(Map<String, dynamic> json) =>
    AccountDetailsReq()
      ..ifscCode = json['ifscCode'] as String?
      ..bankName = json['bankName'] as String?
      ..branch = json['branch'] as String?
      ..accountNumber = json['accountNumber'] as String?
      ..accountHolderName = json['accountHolderName'] as String?
      ..accountType = json['accountType'] as String?;

Map<String, dynamic> _$AccountDetailsReqToJson(AccountDetailsReq instance) =>
    <String, dynamic>{
      'ifscCode': instance.ifscCode,
      'bankName': instance.bankName,
      'branch': instance.branch,
      'accountNumber': instance.accountNumber,
      'accountHolderName': instance.accountHolderName,
      'accountType': instance.accountType,
    };
