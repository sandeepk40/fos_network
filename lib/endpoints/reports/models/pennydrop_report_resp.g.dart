// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pennydrop_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PennydropReportResponse _$PennydropReportResponseFromJson(
        Map<String, dynamic> json) =>
    PennydropReportResponse(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PennydropReportData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PennydropReportResponseToJson(
        PennydropReportResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

PennydropReportData _$PennydropReportDataFromJson(Map<String, dynamic> json) =>
    PennydropReportData(
      loanApplicationId: json['loanApplicationId'] as String?,
      repayerPersona: json['repayerPersona'] as String?,
      verificationMethod: json['verificationMethod'] as String?,
      accountVerificationToolStatus:
          json['accountVerificationToolStatus'] as String?,
      accountHolderName: json['accountHolderName'] as String?,
      accountNumber: json['accountNumber'] as String?,
      accountType: json['accountType'] as String?,
      bankName: json['bankName'] as String?,
      ifscCode: json['ifscCode'] as String?,
      nameMatchResult: json['nameMatchResult'] as String?,
      verifiedAccountHolderName: json['verifiedAccountHolderName'] as String?,
      accountVerificationState: json['accountVerificationState'] as String?,
      bankTransactionResponse: json['bankTransactionResponse'] as String?,
      statusCode: json['statusCode'] as String?,
      bankAccountStatus: json['bankAccountStatus'] as String?,
      bankTransactionRrn: json['bankTransactionRrn'] as String?,
      bankTransactionStatus: json['bankTransactionStatus'] as String?,
      fromCache: json['fromCache'] as String?,
      dateTimeStamp: json['dateTimeStamp'] as String?,
      accountVerified: json['accountVerified'] as bool?,
    )..nameMatchStrength = json['nameMatchStrength'] as String?;

Map<String, dynamic> _$PennydropReportDataToJson(
        PennydropReportData instance) =>
    <String, dynamic>{
      'loanApplicationId': instance.loanApplicationId,
      'repayerPersona': instance.repayerPersona,
      'verificationMethod': instance.verificationMethod,
      'accountVerificationToolStatus': instance.accountVerificationToolStatus,
      'accountHolderName': instance.accountHolderName,
      'accountNumber': instance.accountNumber,
      'accountType': instance.accountType,
      'bankName': instance.bankName,
      'ifscCode': instance.ifscCode,
      'nameMatchResult': instance.nameMatchResult,
      'nameMatchStrength': instance.nameMatchStrength,
      'verifiedAccountHolderName': instance.verifiedAccountHolderName,
      'accountVerificationState': instance.accountVerificationState,
      'bankTransactionResponse': instance.bankTransactionResponse,
      'statusCode': instance.statusCode,
      'bankAccountStatus': instance.bankAccountStatus,
      'bankTransactionRrn': instance.bankTransactionRrn,
      'bankTransactionStatus': instance.bankTransactionStatus,
      'fromCache': instance.fromCache,
      'dateTimeStamp': instance.dateTimeStamp,
      'accountVerified': instance.accountVerified,
    };
