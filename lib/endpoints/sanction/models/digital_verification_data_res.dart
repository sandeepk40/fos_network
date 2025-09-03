import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "digital_verification_data_res.g.dart";

@JsonSerializable()
class DigitalVerificationDataRes {
  DigitalVerificationDataRes(
      {required this.status, this.data, this.errorResponse});

  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "data")
  final ItrBankStatementData? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory DigitalVerificationDataRes.fromJson(Map<String, dynamic> json) =>
      _$DigitalVerificationDataResFromJson(json);

  Map<String, dynamic> toJson() => _$DigitalVerificationDataResToJson(this);
}

@JsonSerializable()
class ItrBankStatementData {
  ItrBankStatementData({
    required this.itrIncomeData,
    required this.bankStatementIncomeData,
  });

  @JsonKey(name: "itrIncomeData")
  final ItrIncomeData? itrIncomeData;
  @JsonKey(name: "bankStatementIncomeData")
  final BankStatementIncomeData? bankStatementIncomeData;

  factory ItrBankStatementData.fromJson(Map<String, dynamic> json) =>
      _$ItrBankStatementDataFromJson(json);

  Map<String, dynamic> toJson() => _$ItrBankStatementDataToJson(this);
}

@JsonSerializable()
class ItrIncomeData {
  ItrIncomeData({
    required this.incomeVerificationData,
  });

  @JsonKey(name: "incomeVerificationData")
  final List<IncomeVerificationData>? incomeVerificationData;

  factory ItrIncomeData.fromJson(Map<String, dynamic> json) =>
      _$ItrIncomeDataFromJson(json);

  Map<String, dynamic> toJson() => _$ItrIncomeDataToJson(this);
}

@JsonSerializable()
class BankStatementIncomeData {
  BankStatementIncomeData({
    required this.bankStatementVerificationData,
  });

  @JsonKey(name: "bankStatementVerificationData")
  final List<BankStatementVerificationData>? bankStatementVerificationData;

  factory BankStatementIncomeData.fromJson(Map<String, dynamic> json) =>
      _$BankStatementIncomeDataFromJson(json);

  Map<String, dynamic> toJson() => _$BankStatementIncomeDataToJson(this);
}

@JsonSerializable()
class IncomeVerificationData {
  IncomeVerificationData({
    required this.modeOfVerification,
    required this.status,
    required this.assessmentYear,
    required this.grossTotalIncome,
    required this.totalTaxesPaid,
    required this.incomeVerificationDocument,
    required this.previousYearsItrOption,
    required this.previousYearItrDocument,
    required this.documentPassword,
    required this.isPasswordProtected,
  });

  @JsonKey(name: "modeOfVerification")
  final String? modeOfVerification;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "assessmentYear")
  final String? assessmentYear;
  @JsonKey(name: "grossTotalIncome")
  final int? grossTotalIncome;
  @JsonKey(name: "totalTaxesPaid")
  final int? totalTaxesPaid;
  @JsonKey(name: "incomeVerificationDocument")
  final List<IncomeVerificationDocument>? incomeVerificationDocument;
  @JsonKey(name: "previousYearsItrOption")
  final String? previousYearsItrOption;
  @JsonKey(name: "previousYearItrDocument")
  final List<IncomeVerificationDocument>? previousYearItrDocument;
  @JsonKey(name: "documentPassword")
  final String? documentPassword;
  @JsonKey(name: "isPasswordProtected")
  final String? isPasswordProtected;

  factory IncomeVerificationData.fromJson(Map<String, dynamic> json) =>
      _$IncomeVerificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$IncomeVerificationDataToJson(this);
}

@JsonSerializable()
class IncomeVerificationDocument {
  IncomeVerificationDocument({
    required this.dmsId,
    required this.documentName,
    required this.incomeProofDocRefId,
  });
  @JsonKey(name: "dmsId")
  final String? dmsId;
  @JsonKey(name: "documentName")
  final String? documentName;
  @JsonKey(name: "incomeProofDocRefId")
  final String? incomeProofDocRefId;

  factory IncomeVerificationDocument.fromJson(Map<String, dynamic> json) =>
      _$IncomeVerificationDocumentFromJson(json);

  Map<String, dynamic> toJson() => _$IncomeVerificationDocumentToJson(this);
}

@JsonSerializable()
class BankStatementVerificationData {
  BankStatementVerificationData({
    required this.incomeModeOfVerification,
    required this.accountNo,
    required this.accountType,
    required this.ifscCode,
    required this.startDate,
    required this.endDate,
    required this.averageQuarterlyBalance,
    required this.inwardChequeReturns,
    required this.outwardChequeReturns,
    required this.amountOfCredit,
    required this.noOfBankStatements,
    required this.averageCredit,
    required this.noOfInwardTransactions,
    required this.noOfOutwardTransactions,
    required this.noOfTransactions,
    required this.numberOfChequeBounces,
    required this.existingEmiAmount,
    required this.minBalanceCharges,
    required this.status,
    required this.salaryCredits,
    required this.bankStatementVerificationdocs,
    required this.consentReceivedTime,
    required this.perfioErrorCodeAndMesssage,
  });

  @JsonKey(name: "incomeModeOfVerification")
  final String? incomeModeOfVerification;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "accountNo")
  final String? accountNo;
  @JsonKey(name: "accountType")
  final String? accountType;
  @JsonKey(name: "ifscCode")
  final String? ifscCode;
  @JsonKey(name: "startDate")
  final String? startDate;
  @JsonKey(name: "endDate")
  final String? endDate;
  @JsonKey(name: "averageQuarterlyBalance")
  final int? averageQuarterlyBalance;
  @JsonKey(name: "inwardChequeReturns")
  final int? inwardChequeReturns;
  @JsonKey(name: "outwardChequeReturns")
  final int? outwardChequeReturns;
  @JsonKey(name: "amountOfCredit")
  final int? amountOfCredit;
  @JsonKey(name: "noOfBankStatements")
  final int? noOfBankStatements;
  @JsonKey(name: "averageCredit")
  final int? averageCredit;
  @JsonKey(name: "noOfInwardTransactions")
  final int? noOfInwardTransactions;
  @JsonKey(name: "noOfOutwardTransactions")
  final int? noOfOutwardTransactions;
  @JsonKey(name: "noOfTransactions")
  final int? noOfTransactions;
  @JsonKey(name: "numberOfChequeBounces")
  final int? numberOfChequeBounces;
  @JsonKey(name: "existingEmiAmount")
  final int? existingEmiAmount;
  @JsonKey(name: "minBalanceCharges")
  final int? minBalanceCharges;
  @JsonKey(name: "salaryCredits")
  final int? salaryCredits;
  @JsonKey(name: "bankStatementVerificationdocs")
  final List<IncomeVerificationDocument>? bankStatementVerificationdocs;
  @JsonKey(name: "consentReceivedTime")
  final String? consentReceivedTime;
  @JsonKey(name: "perfioErrorCodeAndMesssage")
  final String? perfioErrorCodeAndMesssage;

  factory BankStatementVerificationData.fromJson(Map<String, dynamic> json) =>
      _$BankStatementVerificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$BankStatementVerificationDataToJson(this);
}
