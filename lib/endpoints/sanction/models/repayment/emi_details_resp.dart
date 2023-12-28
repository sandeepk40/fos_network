
import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "emi_details_resp.g.dart";

@JsonSerializable()
class EmiDetailsResp {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "data")
  DataResp? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  EmiDetailsResp(
      {required this.status, this.data, this.errorResponse});

  factory EmiDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$EmiDetailsRespFromJson(json);


  Map<String, dynamic> toJson() => _$EmiDetailsRespToJson(this);
}

@JsonSerializable()
class DataResp {
  @JsonKey(name: "repaymentId")
  String? repaymentId;

  @JsonKey(name: "emiAmount")
  double? emiAmount;

  @JsonKey(name: "emiCount")
  int? emiCount;

  @JsonKey(name: "brokenPeriodAdjustment")
  String? brokenPeriodAdjustment;

  @JsonKey(name: "dueDay")
  int? dueDay;

  @JsonKey(name: "amountSanctioned")
  double? amountSanctioned;

  @JsonKey(name: "processingFee")
  double? processingFee;

  @JsonKey(name: "firstInstallmentMonth")
  String? firstInstallmentMonth;

  @JsonKey(name: "installmentMode")
  String? installmentMode;

  @JsonKey(name: "interestChargeType")
  String? interestChargeType;

  @JsonKey(name: "rate")
  double? rate;

  @JsonKey(name: "moratorium")
  String? moratorium;

  @JsonKey(name: "repaymentFrequency")
  String? repaymentFrequency;

  @JsonKey(name: "tenure")
  int? tenure;

  @JsonKey(name: "installmentType")
  String? installmentType;

  DataResp({
    required this.repaymentId,
    required this.emiAmount,
    required this.emiCount,
    required this.brokenPeriodAdjustment,
    required this.dueDay,
    required this.amountSanctioned,
    required this.processingFee,
    required this.firstInstallmentMonth,
    required this.installmentMode,
    required this.interestChargeType,
    required this.moratorium,
    required this.rate,
    required this.repaymentFrequency,
    required this.tenure,
    required this.installmentType,
  });

  factory DataResp.fromJson(Map<String, dynamic> json) => _$DataRespFromJson(json);

  Map<String, dynamic> toJson() => _$DataRespToJson(this);
}
