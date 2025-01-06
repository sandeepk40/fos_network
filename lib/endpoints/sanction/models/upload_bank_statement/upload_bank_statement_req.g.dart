// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_bank_statement_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadBankStatementReq _$UploadBankStatementReqFromJson(
        Map<String, dynamic> json) =>
    UploadBankStatementReq(
      dmsDocIds:
          (json['dmsDocIds'] as List<dynamic>).map((e) => e as String).toList(),
      password: json['password'] as String,
      bankName: json['bankName'] as String,
      modeOfVerification: json['modeOfVerification'] as String,
      applicationId: json['applicationId'] as String,
      customerId: json['customerId'] as String,
      institutionId: json['institutionId'] as String,
    );

Map<String, dynamic> _$UploadBankStatementReqToJson(
        UploadBankStatementReq instance) =>
    <String, dynamic>{
      'dmsDocIds': instance.dmsDocIds,
      'password': instance.password,
      'bankName': instance.bankName,
      'modeOfVerification': instance.modeOfVerification,
      'applicationId': instance.applicationId,
      'customerId': instance.customerId,
      'institutionId': instance.institutionId,
    };
