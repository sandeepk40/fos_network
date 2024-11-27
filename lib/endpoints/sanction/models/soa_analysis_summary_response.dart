import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "soa_analysis_summary_response.g.dart";

@JsonSerializable()
class SoaAnalysisSummaryResponse {
  SoaAnalysisSummaryResponse(
      {required this.status, this.data, this.errorResponse});

  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "data")
  final SoaAnalysisSummaryData? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory SoaAnalysisSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$SoaAnalysisSummaryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SoaAnalysisSummaryResponseToJson(this);
}

@JsonSerializable()
class SoaAnalysisSummaryData {
  @JsonKey(name: "nameOfTheFinancier")
  late String nameOfTheFinancier;

  @JsonKey(name: "loanAmount")
  late int loanAmount;

  @JsonKey(name: "tenure")
  late int tenure;

  @JsonKey(name: "existingEMIAmount")
  late int existingEMIAmount;

  @JsonKey(name: "numberOfEMIsPaid")
  late int numberOfEMIsPaid;

  @JsonKey(name: "emiAmount")
  late int emiAmount;

  @JsonKey(name: "balancePrincipal")
  late int balancePrincipal;

  @JsonKey(name: "repaymentBankAccount")
  late String repaymentBankAccount;

  @JsonKey(name: "imageDocId")
  late String imageDocId;

  @JsonKey(name: "isOtherFinancialLoanSOA")
  late bool isOtherFinancialLoanSOA;

  @JsonKey(name: "isOtherAnyDPDInstanceInSOAOrRepayment")
  late bool isOtherAnyDPDInstanceInSOAOrRepayment;

  @JsonKey(name: "soaAnalysisDPDResponse")
  late List<DPDSummaryResponse> dpdSummary;

  SoaAnalysisSummaryData({
    required this.nameOfTheFinancier,
    required this.loanAmount,
    required this.tenure,
    required this.existingEMIAmount,
    required this.numberOfEMIsPaid,
    required this.emiAmount,
    required this.balancePrincipal,
    required this.repaymentBankAccount,
    required this.imageDocId,
    required this.isOtherFinancialLoanSOA,
    required this.isOtherAnyDPDInstanceInSOAOrRepayment,
    required this.dpdSummary,
  });

  factory SoaAnalysisSummaryData.fromJson(Map<String, dynamic> json) =>
      _$SoaAnalysisSummaryDataFromJson(json);

  Map<String, dynamic> toJson() => _$SoaAnalysisSummaryDataToJson(this);
}

@JsonSerializable()
class DPDSummaryResponse{
  @JsonKey(name: "recentLoanPeriod")
  late String recentLoanPeriod;

  @JsonKey(name: "dpdBucket")
  late String dpdBucket;

  @JsonKey(name: "numberOfInstance")
  late int numberOfInstance;

  DPDSummaryResponse({
    required this.recentLoanPeriod,
    required this.dpdBucket,
    required this.numberOfInstance,
  });

  factory DPDSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$DPDSummaryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DPDSummaryResponseToJson(this);
}