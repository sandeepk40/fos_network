import "package:json_annotation/json_annotation.dart";

part "repayment_form_data_resp.g.dart";

@JsonSerializable()
class RepaymentFormDataResp {
  @JsonKey(name: "status")
  final String? status;

  @JsonKey(name: "data")
  final RepaymentFormData? data;

  RepaymentFormDataResp({
    this.status,
    this.data,
  });

  factory RepaymentFormDataResp.fromJson(Map<String, dynamic> json) {
    return _$RepaymentFormDataRespFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$RepaymentFormDataRespToJson(this);
  }
}

@JsonSerializable()
class RepaymentFormData {
  @JsonKey(name: "repaymentFrequency")
  final String repaymentFrequency;

  @JsonKey(name: "dueDay")
  final int dueDay;

  @JsonKey(name: "firstInstalmentMonth")
  final String firstInstalmentMonth;

  @JsonKey(name: "instalmentType")
  final String instalmentType;

  @JsonKey(name: "instalmentMode")
  final String instalmentMode;

  @JsonKey(name: "amount")
  final double amount;

  @JsonKey(name: "rate")
  final double rate;

  @JsonKey(name: "tenure")
  final int tenure;

  @JsonKey(name: "nonEquatedBaseOn")
  final String? nonEquatedBaseOn;

  @JsonKey(name: "customerRate")
  final double customerRate;

  @JsonKey(name: "dealerSubvention")
  final String dealerSubvention;

  @JsonKey(name: "creditDays")
  final String creditDays;

  @JsonKey(name: "gradeSlabParam")
  final List<GradeSlabData> gradeSlabParam;

  RepaymentFormData(
      this.repaymentFrequency,
      this.dueDay,
      this.firstInstalmentMonth,
      this.instalmentType,
      this.instalmentMode,
      this.amount,
      this.rate,
      this.tenure,
      this.nonEquatedBaseOn,
      this.customerRate,
      this.dealerSubvention,
      this.creditDays,
      this.gradeSlabParam);

  factory RepaymentFormData.fromJson(Map<String, dynamic> json) =>
      _$RepaymentFormDataFromJson(json);

  Map<String, dynamic> toJson() => _$RepaymentFormDataToJson(this);
}

@JsonSerializable()
class GradeSlabData {
  @JsonKey(name: "fromInstallmentNO")
  final String fromInstallmentNO;

  @JsonKey(name: "toInstallmentNO")
  final String toInstallmentNO;

  @JsonKey(name: "rateRecoveryInstallmentAmount")
  final double rateRecoveryInstallmentAmount;

  GradeSlabData(
      {required this.fromInstallmentNO,
        required this.toInstallmentNO,
        required this.rateRecoveryInstallmentAmount});

  factory GradeSlabData.fromJson(Map<String, dynamic> json) =>
      GradeSlabData(
        fromInstallmentNO: json['fromInstallmentNO'] as String,
        toInstallmentNO: json['toInstallmentNO'] as String,
        rateRecoveryInstallmentAmount:
        double.parse((json['rateRecoveryInstallmentAmount'] as num).toDouble().toStringAsFixed(2)),
      );


  Map<String, dynamic> toJson() => _$GradeSlabDataToJson(this);
}
