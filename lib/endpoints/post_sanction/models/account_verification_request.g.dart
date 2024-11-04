// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_verification_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountVerificationRequest _$AccountVerificationRequestFromJson(
        Map<String, dynamic> json) =>
    AccountVerificationRequest(
      json['customerId'] as String,
      json['ifscCodeUuid'] as String,
      json['ifscCode'] as String,
      json['bankName'] as String,
      json['accountNumber'] as String,
      json['accountHolderName'] as String,
      json['accountType'] as String,
      json['bankBranchName'] as String,
    );

Map<String, dynamic> _$AccountVerificationRequestToJson(
        AccountVerificationRequest instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'ifscCodeUuid': instance.ifscCodeUuid,
      'ifscCode': instance.ifscCode,
      'bankName': instance.bankName,
      'accountNumber': instance.accountNumber,
      'accountHolderName': instance.accountHolderName,
      'accountType': instance.accountType,
      'bankBranchName': instance.bankBranchName,
    };
