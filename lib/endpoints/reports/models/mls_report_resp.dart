import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "mls_report_resp.g.dart";

@JsonSerializable()
class MLSReportResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  MLSReportData? data;

  MLSReportResponse({required this.status, this.data, this.errorResponse});

  factory MLSReportResponse.fromJson(Map<String, dynamic> json) {
    return _$MLSReportResponseFromJson(json);
  }
}

@JsonSerializable()
class MLSReportData {
  @JsonKey(name: "input")
  final MLSInput input;
  @JsonKey(name: "result")
  final MLSResult result;

  MLSReportData({required this.input, required this.result});

  factory MLSReportData.fromJson(Map<String, dynamic> json) =>
      _$MLSReportDataFromJson(json);
}

@JsonSerializable()
class MLSInput {
  @JsonKey(name: "applicationDate")
  final String applicationDate;

  @JsonKey(name: "applicationNo")
  final String applicationNo;

  @JsonKey(name: "customerName")
  final String applicantName;

  @JsonKey(name: "mobileNo")
  final String mobileNo;

  @JsonKey(name: "applicantDob")
  final String applicantDob;

  @JsonKey(name: "financeAmount", defaultValue: "")
  final String? financeAmount;

  @JsonKey(name: "loanTenure")
  final String loanTenure;

  @JsonKey(name: "mlsFor", defaultValue: "")
  final String? mlsFor;

  @JsonKey(name: "tenure", defaultValue: "")
  final String? tenure;

  @JsonKey(name: "financeAmountPercent", defaultValue: "")
  final String? financeAmountPercent;

  @JsonKey(name: "addInsuranceToLoan", defaultValue: false)
  final bool? addInsuranceToLoan;

  MLSInput({
    required this.applicationDate,
    required this.applicationNo,
    required this.applicantName,
    required this.mobileNo,
    required this.applicantDob,
    required this.financeAmount,
    required this.loanTenure,
    required this.mlsFor,
    required this.tenure,
    required this.financeAmountPercent,
    required this.addInsuranceToLoan,
  });

  factory MLSInput.fromJson(Map<String, dynamic> json) =>
      _$MLSInputFromJson(json);
}

@JsonSerializable()
class MLSResult {
  @JsonKey(name: "premiumAmount")
  final double premiumAmount;

  @JsonKey(name: "insuranceCompany")
  final String insuranceCompany;

  @JsonKey(name: "miblProduct")
  final String miblProduct;

  MLSResult({
    required this.premiumAmount,
    required this.insuranceCompany,
    required this.miblProduct,
  });

  factory MLSResult.fromJson(Map<String, dynamic> json) =>
      _$MLSResultFromJson(json);
}
