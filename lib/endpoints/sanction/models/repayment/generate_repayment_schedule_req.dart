import "package:json_annotation/json_annotation.dart";

part "generate_repayment_schedule_req.g.dart";

@JsonSerializable()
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
  // @JsonKey(name: "brokenPeriodAdjustment")
  // String brokenPeriodAdjustment;
  // @JsonKey(name: "interestChargeType")
  // String interestChargeType;
  // @JsonKey(name: "moratorium")
  // String moratorium;
  @JsonKey(name: "loanApplicationId")
  String loanApplicationId;
  @JsonKey(name: "amount")
  double amount;
  // @JsonKey(name: "rate")
  // double rate;
  @JsonKey(name: "tenure")
  int tenure;

  GenerateRepaymentScheduleReq({
    required this.repaymentFrequency,
    required this.dueDay,
    required this.firstInstalmentMonth,
    required this.instalmentType,
    required this.instalmentMode,
    // required this.brokenPeriodAdjustment,
    // required this.interestChargeType,
    // required this.moratorium,
    required this.loanApplicationId,
    required this.amount,
    // required this.rate,
    required this.tenure,
  });

  factory GenerateRepaymentScheduleReq.fromJson(Map<String, dynamic> json) =>
      _$GenerateRepaymentScheduleReqFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateRepaymentScheduleReqToJson(this);
}
