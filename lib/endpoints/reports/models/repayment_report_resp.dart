import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "repayment_report_resp.g.dart";

@JsonSerializable()
class RepaymentReportResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  RepaymentReportData? data;

  RepaymentReportResponse(
      {required this.status, this.data, this.errorResponse});

  factory RepaymentReportResponse.fromJson(Map<String, dynamic> json) {
    return _$RepaymentReportResponseFromJson(json);
  }
}

@JsonSerializable()
class RepaymentReportData {
  @JsonKey(name: "input")
  final RepaymentInput input;
  @JsonKey(name: "result")
  final EMIDetails result;

  RepaymentReportData({required this.input, required this.result});

  factory RepaymentReportData.fromJson(Map<String, dynamic> json) =>
      _$RepaymentReportDataFromJson(json);
}

@JsonSerializable()
class RepaymentInput {

  @JsonKey(name: "repaymentId")
  final String? repaymentId;

  @JsonKey(name: "emiAmount")
  final double? emiAmount;

  @JsonKey(name: "emiCount")
  final int? emiCount;

  @JsonKey(name: "brokenPeriodAdjustment")
  final String? brokenPeriodAdjustment;

  @JsonKey(name: "dueDay")
  final int dueDay;

  @JsonKey(name: "amountSanctioned")
  final double? amountSanctioned;

  @JsonKey(name: "processingFee")
  final double? processingFee;

  @JsonKey(name: "firstInstallmentMonth")
  final String firstInstallmentMonth;

  @JsonKey(name: "installmentMode")
  final String installmentMode;

  @JsonKey(name: "interestChargeType")
  final String? interestChargeType;

  @JsonKey(name: "moratorium")
  final String? moratorium;

  @JsonKey(name: "rate")
  final double rate;

  @JsonKey(name: "customerRate")
  final double? customerRate;

  @JsonKey(name: "repaymentFrequency")
  final String repaymentFrequency;

  @JsonKey(name: "tenure")
  final int tenure;

  @JsonKey(name: "installmentType")
  final String installmentType;

  @JsonKey(name: "finnoneApplicationNumber")
  final String? finnoneApplicationNumber;

  @JsonKey(name: "finnoneCustomerNumber")
  final String? finnoneCustomerNumber;

  @JsonKey(name: "stampDutyFee")
  final double? stampDutyFee;

  @JsonKey(name: "createdAt")
  final String? createdAt;

  @JsonKey(name: "nonEquatedBaseOn")
  final String? nonEquatedBaseOn;

  @JsonKey(name: "moratoriumHandling")
  final String? moratoriumHandling;

  @JsonKey(name: "moratoriumType")
  final String? moratoriumType;

  @JsonKey(name: "stockOnHand")
  final String? stockOnHand;

  @JsonKey(name: "parentContractNumber")
  final String? parentContractNumber;

  @JsonKey(name: "previousContractTenure")
  final String? previousContractTenure;

  @JsonKey(name: "averageEMI")
  final double? averageEMI;

  @JsonKey(name: "creditDays")
  final int creditDays;

  @JsonKey(name: "dealerSubvention")
  final String dealerSubvention;

  RepaymentInput({
    this.repaymentId,
    this.emiAmount,
    this.emiCount,
    this.brokenPeriodAdjustment,
    required this.dueDay,
     this.amountSanctioned,
    this.processingFee,
    required this.firstInstallmentMonth,
    required this.installmentMode,
     this.interestChargeType,
    this.moratorium,
    required this.rate,
    this.customerRate,
    required this.repaymentFrequency,
    required this.tenure,
    required this.installmentType,
    this.finnoneApplicationNumber,
    this.finnoneCustomerNumber,
    this.stampDutyFee,
    this.createdAt,
    this.nonEquatedBaseOn,
    this.moratoriumHandling,
    this.moratoriumType,
    this.stockOnHand,
    this.parentContractNumber,
    this.previousContractTenure,
    this.averageEMI,
    required this.creditDays,
    required this.dealerSubvention,
  });

  factory RepaymentInput.fromJson(Map<String, dynamic> json) =>
      _$RepaymentInputFromJson(json);
}

@JsonSerializable()
class EMIDetails {
  @JsonKey(name: "customerIRR")
  final String? customerIRR;

  @JsonKey(name: "bankIRR")
  final String? bankIRR;

  @JsonKey(name:"installmentType")
  final String? installmentType;

  @JsonKey(name: "amountSanctioned")
  final double? amountSanctioned;

  @JsonKey(name: "tenure")
  final int? tenure;

  @JsonKey(name: "rate")
  final double? rate;

  @JsonKey(name: "installmentDetails")
  List<InstallmentDetail> installmentDetails;

  @JsonKey(name: "installmentsStructure")
  List<InstallmentsStructure> installmentsStructure;

  EMIDetails({
    this.customerIRR,
    this.bankIRR,
    this.amountSanctioned,
    this.tenure,
    this.rate,
    this.installmentType,
    required this.installmentDetails,
    required this.installmentsStructure,
  });

  factory EMIDetails.fromJson(Map<String, dynamic> json) => _$EMIDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$EMIDetailsToJson(this);
}
@JsonSerializable()
class InstallmentDetail {
  @JsonKey(name: "installmentId")
  String installmentId;
  @JsonKey(name: "installmentNo")
  int installmentNo;
  @JsonKey(name: "installmentDate")
  String installmentDate;
  @JsonKey(name: "minimumInstallmentAmount")
  double? minimumInstallmentAmount;
  @JsonKey(name: "valid")
  bool? valid;
  @JsonKey(name: "installmentAmount")
  double installmentAmount;

  InstallmentDetail({
    required this.installmentId,
    required this.installmentNo,
    required this.installmentDate,
    required this.installmentAmount,
    this.minimumInstallmentAmount,
    this.valid,
  });

  factory InstallmentDetail.fromJson(Map<String, dynamic> json) => _$InstallmentDetailFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentDetailToJson(this);
}

@JsonSerializable()
class InstallmentsStructure {
  @JsonKey(name: "installmentAmount")
  int installmentAmount;
  @JsonKey(name: "fromInstallmentNo")
  int fromInstallmentNo;
  @JsonKey(name: "toInstallmentNo")
  int toInstallmentNo;

  InstallmentsStructure({
    required this.installmentAmount,
    required this.fromInstallmentNo,
    required this.toInstallmentNo,
  });

  factory InstallmentsStructure.fromJson(Map<String, dynamic> json) => _$InstallmentsStructureFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentsStructureToJson(this);
}
