// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'penny_drop_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PennyDropRequest _$PennyDropRequestFromJson(Map<String, dynamic> json) =>
    PennyDropRequest(
      customerId: json['customerId'] as String? ?? "",
      ifscCodeUuid: json['ifscCodeUuid'] as String? ?? "",
      ifscCode: json['ifscCode'] as String? ?? "",
      bankName: json['bankName'] as String? ?? "",
      accountNumber: json['accountNumber'] as String? ?? "",
      accountHolderName: json['accountHolderName'] as String? ?? "",
      accountType: json['accountType'] as String? ?? "",
      bankBranchName: json['bankBranchName'] as String? ?? "",
    );

Map<String, dynamic> _$PennyDropRequestToJson(PennyDropRequest instance) =>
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
