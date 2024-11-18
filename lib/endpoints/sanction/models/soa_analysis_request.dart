import "package:json_annotation/json_annotation.dart";

part "soa_analysis_request.g.dart";

@JsonSerializable(explicitToJson: true)
class SOAAnalysisRequest {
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

  @JsonKey(name: "uploadSOAList")
  late UploadSOADoc uploadSOADoc;

  @JsonKey(name: "isOtherFinancialLoanSOA")
  late bool isOtherFinancialLoanSOA;

  @JsonKey(name: "isOtherAnyDPDInstanceInSOAOrRepayment")
  late bool isOtherAnyDPDInstanceInSOAOrRepayment;

  @JsonKey(name: "dpdSummary")
  late List<DPDSummary> dpdSummary;

  SOAAnalysisRequest({
    required this.nameOfTheFinancier,
    required this.loanAmount,
    required this.tenure,
    required this.existingEMIAmount,
    required this.numberOfEMIsPaid,
    required this.emiAmount,
    required this.balancePrincipal,
    required this.repaymentBankAccount,
    required this.uploadSOADoc,
    required this.isOtherFinancialLoanSOA,
    required this.isOtherAnyDPDInstanceInSOAOrRepayment,
    required this.dpdSummary,
  });

  factory SOAAnalysisRequest.fromJson(Map<String, dynamic> json) =>
      _$SOAAnalysisRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SOAAnalysisRequestToJson(this);
}

@JsonSerializable()
class UploadSOADoc {
  @JsonKey(name: "imageTitle")
  late String imageTitle;

  @JsonKey(name: "imageDocId")
  late String imageDocId;

  @JsonKey(name: "imageName")
  late String imageName;

  UploadSOADoc({
    required this.imageTitle,
    required this.imageDocId,
    required this.imageName,
  });

  factory UploadSOADoc.fromJson(Map<String, dynamic> json) =>
      _$UploadSOADocFromJson(json);

  Map<String, dynamic> toJson() => _$UploadSOADocToJson(this);
}

@JsonSerializable()
class DPDSummary {
  @JsonKey(name: "recentLoanPeriod")
  late String recentLoanPeriod;

  @JsonKey(name: "dpdBucket")
  late String dpdBucket;

  @JsonKey(name: "numberOfInstance")
  late int numberOfInstance;

  DPDSummary({
    required this.recentLoanPeriod,
    required this.dpdBucket,
    required this.numberOfInstance,
  });

  factory DPDSummary.fromJson(Map<String, dynamic> json) =>
      _$DPDSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$DPDSummaryToJson(this);
}
