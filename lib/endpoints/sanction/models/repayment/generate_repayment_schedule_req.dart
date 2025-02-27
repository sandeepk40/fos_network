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
  @JsonKey(name: "customerRate")
  double customerRate;
  @JsonKey(name: "tenure")
  int tenure;
  @JsonKey(name: "nonEquatedBaseOn")
  String? nonEquatedBaseOn;
  @JsonKey(name: "dealerSubvention")
  String? dealerSubvention;
  @JsonKey(name: "creditDays")
  String? creditDays;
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
    required this.nonEquatedBaseOn,
    required this.dealerSubvention,
    required this.creditDays,
    required this.gradeSlabParamReq,
    required this.customerRate,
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

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is GradeSlabParamReq &&
            other.fromInstallmentNO == fromInstallmentNO &&
            other.toInstallmentNO == toInstallmentNO &&
            other.rateRecoveryInstallmentAmount == rateRecoveryInstallmentAmount;
  }

  @override
  String toString() {
    return "{fromInstallmentNO: $fromInstallmentNO, toInstallmentNO: $toInstallmentNO, rateRecoveryInstallmentAmount: $rateRecoveryInstallmentAmount}";
  }

  @override
  // TODO: implement hashCode
  int get hashCode =>
      fromInstallmentNO.hashCode ^
      toInstallmentNO.hashCode ^
      rateRecoveryInstallmentAmount.hashCode;

  factory GradeSlabParamReq.fromJson(Map<String, dynamic> json) =>
      _$GradeSlabParamReqFromJson(json);

  Map<String, dynamic> toJson() => _$GradeSlabParamReqToJson(this);
}
