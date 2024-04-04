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
  final RepaymentResult result;

  RepaymentReportData({required this.input, required this.result});

  factory RepaymentReportData.fromJson(Map<String, dynamic> json) =>
      _$RepaymentReportDataFromJson(json);
}

@JsonSerializable()
class RepaymentInput {
  @JsonKey(name: "brokenPeriodAdjustment")
  final String brokenPeriodAdjustment;

  @JsonKey(name: "dueDay")
  final int dueDay;

  @JsonKey(name: "amountSanctioned")
  final double amountSanctioned;

  @JsonKey(name: "firstInstallmentMonth")
  final String firstInstallmentMonth;

  @JsonKey(name: "installmentMode")
  final String installmentMode;

  @JsonKey(name: "interestChargeType")
  final String interestChargeType;

  @JsonKey(name: "moratorium")
  final String moratorium;

  @JsonKey(name: "rate")
  final double rate;

  @JsonKey(name: "repaymentFrequency")
  final String repaymentFrequency;

  @JsonKey(name: "tenure")
  final int tenure;

  @JsonKey(name: "installmentType")
  final String installmentType;

  RepaymentInput({
    required this.brokenPeriodAdjustment,
    required this.dueDay,
    required this.amountSanctioned,
    required this.firstInstallmentMonth,
    required this.installmentMode,
    required this.interestChargeType,
    required this.moratorium,
    required this.rate,
    required this.repaymentFrequency,
    required this.tenure,
    required this.installmentType,
  });

  factory RepaymentInput.fromJson(Map<String, dynamic> json) =>
      _$RepaymentInputFromJson(json);
}

@JsonSerializable()
class RepaymentResult {
  final List<EMIDetails> emiDetails;

  RepaymentResult({required this.emiDetails});

  factory RepaymentResult.fromJson(Map<String, dynamic> json) =>
      _$RepaymentResultFromJson(json);
}

@JsonSerializable()
class EMIDetails {
  @JsonKey(name: "installmentNo")
  final int installmentNo;
  @JsonKey(name: "installmentDate")
  final String installmentDate;
  @JsonKey(name: "installmentAmount")
  final double installmentAmount;

  EMIDetails(
      {required this.installmentNo,
      required this.installmentAmount,
      required this.installmentDate});

  factory EMIDetails.fromJson(Map<String, dynamic> json) =>
      _$EMIDetailsFromJson(json);
}
