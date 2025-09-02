// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'digital_verification_data_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DigitalVerificationDataRes _$DigitalVerificationDataResFromJson(
        Map<String, dynamic> json) =>
    DigitalVerificationDataRes(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : ItrBankStatementData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DigitalVerificationDataResToJson(
        DigitalVerificationDataRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

ItrBankStatementData _$ItrBankStatementDataFromJson(
        Map<String, dynamic> json) =>
    ItrBankStatementData(
      itrIncomeData: json['itrIncomeData'] == null
          ? null
          : ItrIncomeData.fromJson(
              json['itrIncomeData'] as Map<String, dynamic>),
      bankStatementIncomeData: json['bankStatementIncomeData'] == null
          ? null
          : BankStatementIncomeData.fromJson(
              json['bankStatementIncomeData'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ItrBankStatementDataToJson(
        ItrBankStatementData instance) =>
    <String, dynamic>{
      'itrIncomeData': instance.itrIncomeData,
      'bankStatementIncomeData': instance.bankStatementIncomeData,
    };

ItrIncomeData _$ItrIncomeDataFromJson(Map<String, dynamic> json) =>
    ItrIncomeData(
      incomeVerificationData: (json['incomeVerificationData'] as List<dynamic>?)
          ?.map(
              (e) => IncomeVerificationData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ItrIncomeDataToJson(ItrIncomeData instance) =>
    <String, dynamic>{
      'incomeVerificationData': instance.incomeVerificationData,
    };

BankStatementIncomeData _$BankStatementIncomeDataFromJson(
        Map<String, dynamic> json) =>
    BankStatementIncomeData(
      bankStatementVerificationData: (json['bankStatementVerificationData']
              as List<dynamic>?)
          ?.map((e) =>
              BankStatementVerificationData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BankStatementIncomeDataToJson(
        BankStatementIncomeData instance) =>
    <String, dynamic>{
      'bankStatementVerificationData': instance.bankStatementVerificationData,
    };

IncomeVerificationData _$IncomeVerificationDataFromJson(
        Map<String, dynamic> json) =>
    IncomeVerificationData(
      modeOfVerification: json['modeOfVerification'] as String?,
      status: json['status'] as String?,
      assessmentYear: json['assessmentYear'] as String?,
      grossTotalIncome: (json['grossTotalIncome'] as num?)?.toInt(),
      totalTaxesPaid: (json['totalTaxesPaid'] as num?)?.toInt(),
      incomeVerificationDocument: (json['incomeVerificationDocument']
              as List<dynamic>?)
          ?.map((e) =>
              IncomeVerificationDocument.fromJson(e as Map<String, dynamic>))
          .toList(),
      previousYearsItrOption: json['previousYearsItrOption'] as String?,
      previousYearItrDocument: (json['previousYearItrDocument']
              as List<dynamic>?)
          ?.map((e) =>
              IncomeVerificationDocument.fromJson(e as Map<String, dynamic>))
          .toList(),
      documentPassword: json['documentPassword'] as String?,
      isPasswordProtected: json['isPasswordProtected'] as String?,
    );

Map<String, dynamic> _$IncomeVerificationDataToJson(
        IncomeVerificationData instance) =>
    <String, dynamic>{
      'modeOfVerification': instance.modeOfVerification,
      'status': instance.status,
      'assessmentYear': instance.assessmentYear,
      'grossTotalIncome': instance.grossTotalIncome,
      'totalTaxesPaid': instance.totalTaxesPaid,
      'incomeVerificationDocument': instance.incomeVerificationDocument,
      'previousYearsItrOption': instance.previousYearsItrOption,
      'previousYearItrDocument': instance.previousYearItrDocument,
      'documentPassword': instance.documentPassword,
      'isPasswordProtected': instance.isPasswordProtected,
    };

IncomeVerificationDocument _$IncomeVerificationDocumentFromJson(
        Map<String, dynamic> json) =>
    IncomeVerificationDocument(
      dmsId: json['dmsId'] as String?,
      documentName: json['documentName'] as String?,
      incomeProofDocRefId: json['incomeProofDocRefId'] as String?,
    );

Map<String, dynamic> _$IncomeVerificationDocumentToJson(
        IncomeVerificationDocument instance) =>
    <String, dynamic>{
      'dmsId': instance.dmsId,
      'documentName': instance.documentName,
      'incomeProofDocRefId': instance.incomeProofDocRefId,
    };

BankStatementVerificationData _$BankStatementVerificationDataFromJson(
        Map<String, dynamic> json) =>
    BankStatementVerificationData(
      incomeModeOfVerification: json['incomeModeOfVerification'] as String?,
      accountNo: json['accountNo'] as String?,
      accountType: json['accountType'] as String?,
      ifscCode: json['ifscCode'] as String?,
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      averageQuarterlyBalance:
          (json['averageQuarterlyBalance'] as num?)?.toInt(),
      inwardChequeReturns: (json['inwardChequeReturns'] as num?)?.toInt(),
      outwardChequeReturns: (json['outwardChequeReturns'] as num?)?.toInt(),
      amountOfCredit: (json['amountOfCredit'] as num?)?.toInt(),
      noOfBankStatements: (json['noOfBankStatements'] as num?)?.toInt(),
      averageCredit: (json['averageCredit'] as num?)?.toInt(),
      noOfInwardTransactions: (json['noOfInwardTransactions'] as num?)?.toInt(),
      noOfOutwardTransactions:
          (json['noOfOutwardTransactions'] as num?)?.toInt(),
      noOfTransactions: (json['noOfTransactions'] as num?)?.toInt(),
      numberOfChequeBounces: (json['numberOfChequeBounces'] as num?)?.toInt(),
      existingEmiAmount: (json['existingEmiAmount'] as num?)?.toInt(),
      minBalanceCharges: (json['minBalanceCharges'] as num?)?.toInt(),
      status: json['status'] as String?,
      salaryCredits: (json['salaryCredits'] as num?)?.toInt(),
      bankStatementVerificationdocs: (json['bankStatementVerificationdocs']
              as List<dynamic>?)
          ?.map((e) =>
              IncomeVerificationDocument.fromJson(e as Map<String, dynamic>))
          .toList(),
      consentReceivedTime: json['consentReceivedTime'] as String?,
      perfioErrorCodeAndMesssage: json['perfioErrorCodeAndMesssage'] as String?,
    );

Map<String, dynamic> _$BankStatementVerificationDataToJson(
        BankStatementVerificationData instance) =>
    <String, dynamic>{
      'incomeModeOfVerification': instance.incomeModeOfVerification,
      'status': instance.status,
      'accountNo': instance.accountNo,
      'accountType': instance.accountType,
      'ifscCode': instance.ifscCode,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'averageQuarterlyBalance': instance.averageQuarterlyBalance,
      'inwardChequeReturns': instance.inwardChequeReturns,
      'outwardChequeReturns': instance.outwardChequeReturns,
      'amountOfCredit': instance.amountOfCredit,
      'noOfBankStatements': instance.noOfBankStatements,
      'averageCredit': instance.averageCredit,
      'noOfInwardTransactions': instance.noOfInwardTransactions,
      'noOfOutwardTransactions': instance.noOfOutwardTransactions,
      'noOfTransactions': instance.noOfTransactions,
      'numberOfChequeBounces': instance.numberOfChequeBounces,
      'existingEmiAmount': instance.existingEmiAmount,
      'minBalanceCharges': instance.minBalanceCharges,
      'salaryCredits': instance.salaryCredits,
      'bankStatementVerificationdocs': instance.bankStatementVerificationdocs,
      'consentReceivedTime': instance.consentReceivedTime,
      'perfioErrorCodeAndMesssage': instance.perfioErrorCodeAndMesssage,
    };
