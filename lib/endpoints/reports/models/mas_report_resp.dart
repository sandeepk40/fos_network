import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "mas_report_resp.g.dart";

@JsonSerializable()
class MASReportResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  MASReportData? data;

  MASReportResponse({required this.status, this.data, this.errorResponse});

  factory MASReportResponse.fromJson(Map<String, dynamic> json) {
    return _$MASReportResponseFromJson(json);
  }
}

@JsonSerializable()
class MASReportData {
  @JsonKey(name: "input")
  final MASInput input;
  @JsonKey(name: "result")
  final MASResult result;

  MASReportData({required this.input, required this.result});

  factory MASReportData.fromJson(Map<String, dynamic> json) =>
      _$MASReportDataFromJson(json);
}

@JsonSerializable()
class MASInput {
  @JsonKey(name: "masApplicable")
  final String masApplicable;

  @JsonKey(name: "planOptions")
  final String planOptions;

  @JsonKey(name: "coverType")
  final String coverType;

  @JsonKey(name: "coverageOptions")
  final String coverageOptions;

  @JsonKey(name: "customerName")
  final String applicantName;

  @JsonKey(name: "applicantGender")
  final String applicantGender;

  @JsonKey(name: "applicantDob")
  final String applicantDob;

  @JsonKey(name: "mobileNo")
  final String mobileNo;

  @JsonKey(name: "applicationDate")
  final String applicationDate;

  @JsonKey(name: "loanTenure")
  final String loanTenure;

  @JsonKey(name: "vertical")
  final String vertical;

  @JsonKey(name: "nomineeName")
  final String nomineeName;

  @JsonKey(name: "nomineeGender")
  final String nomineeGender;

  @JsonKey(name: "nomineeDob")
  final String nomineeDob;

  @JsonKey(name: "nomineeAge")
  final int nomineeAge;

  @JsonKey(name: "nomineeRelation")
  final String nomineeRelation;

  @JsonKey(name: "sumAssured")
  final double sumAssured;

  @JsonKey(name: "insured")
  final List<Insured> insured;

  @JsonKey(name: "applicationNo", defaultValue: "")
  final String? applicationNo;

  @JsonKey(name: "addInsuranceToLoan", defaultValue: false)
  final bool? addInsuranceToLoan;

  MASInput({
    required this.masApplicable,
    required this.planOptions,
    required this.coverType,
    required this.coverageOptions,
    required this.applicantName,
    required this.applicantGender,
    required this.applicantDob,
    required this.mobileNo,
    required this.applicationDate,
    required this.loanTenure,
    required this.vertical,
    required this.nomineeName,
    required this.nomineeGender,
    required this.nomineeDob,
    required this.nomineeAge,
    required this.nomineeRelation,
    required this.sumAssured,
    required this.insured,
    required this.applicationNo,
    required this.addInsuranceToLoan,
  });

  factory MASInput.fromJson(Map<String, dynamic> json) =>
      _$MASInputFromJson(json);
}

@JsonSerializable()
class Insured {
  @JsonKey(name: "insuredName")
  final String insuredName;

  @JsonKey(name: "dob")
  final String insuredDOB;
  @JsonKey(name: "insuredGender")
  final String insuredGender;
  @JsonKey(name: "relationWithApplicant")
  final String insuredRelationship;

  Insured(
      {required this.insuredName,
      required this.insuredDOB,
      required this.insuredGender,
      required this.insuredRelationship});

  factory Insured.fromJson(Map<String, dynamic> json) =>
      _$InsuredFromJson(json);
}

@JsonSerializable()
class MASResult {
  @JsonKey(name: "premiumAmount")
  final double premiumAmount;

  @JsonKey(name: "insuranceCompany")
  final String insuranceCompany;

  MASResult({required this.premiumAmount, required this.insuranceCompany});

  factory MASResult.fromJson(Map<String, dynamic> json) =>
      _$MASResultFromJson(json);
}
