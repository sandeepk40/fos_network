import "package:json_annotation/json_annotation.dart";

part "generate_repayment_schedule_req.g.dart";

@JsonSerializable(explicitToJson: true)
class GenerateRepaymentScheduleReq {
  @JsonKey(name: "repaymentFrequency")
  String repaymentFrequency;
  @JsonKey(name: "dueDay")
  String dueDay;
  @JsonKey(name: "firstInstalmentMonth")
  String firstInstalmentMonth;
  @JsonKey(name: "instalmentType")
  String instalmentType;
  @JsonKey(name: "instalmentMode")
  String instalmentMode;
  @JsonKey(name: "loanApplicationId")
  String loanApplicationId;
  @JsonKey(name: "amount")
  double amount;
  @JsonKey(name: "rate")
  double rate;
  @JsonKey(name: "tenure")
  int tenure;
  @JsonKey(name: "nonEquatedBaseOn")
  String? nonEquatedBaseOn;
  @JsonKey(name: "gradeSlabParam")
  List<GradeSlabParamReq>? gradeSlabParamReq;

  GenerateRepaymentScheduleReq({
    required this.repaymentFrequency,
    required this.dueDay,
    required this.firstInstalmentMonth,
    required this.instalmentType,
    required this.instalmentMode,
    required this.loanApplicationId,
    required this.amount,
    required this.rate,
    required this.tenure,
    this.nonEquatedBaseOn,
    this.gradeSlabParamReq,
  });

  factory GenerateRepaymentScheduleReq.fromJson(Map<String, dynamic> json) =>
      _$GenerateRepaymentScheduleReqFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateRepaymentScheduleReqToJson(this);
}

@JsonSerializable()
class GradeSlabParamReq {
  @JsonKey(name: "fromInstallmentNO")
  String fromInstallmentNO;
  @JsonKey(name: "toInstallmentNO")
  String toInstallmentNO;
  @JsonKey(name: "rateRecoveryInstallmentAmount")
  String rateRecoveryInstallmentAmount;

  GradeSlabParamReq({
    required this.fromInstallmentNO,
    required this.toInstallmentNO,
    required this.rateRecoveryInstallmentAmount
  });

  factory GradeSlabParamReq.fromJson(Map<String, dynamic> json) =>
      _$GradeSlabParamReqFromJson(json);

  Map<String, dynamic> toJson() => _$GradeSlabParamReqToJson(this);
}
