import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "generate_repayment_schedule_resp.g.dart";

@JsonSerializable()
class GenerateRepaymentScheduleResp {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "data")
  Data? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  GenerateRepaymentScheduleResp(
      {required this.status, this.data, this.errorResponse});

  factory GenerateRepaymentScheduleResp.fromJson(Map<String, dynamic> json) =>
      _$GenerateRepaymentScheduleRespFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateRepaymentScheduleRespToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "totalAmount")
  double? totalAmount;

  @JsonKey(name: "bankIRR")
  String? bankIRR;

  @JsonKey(name: "customerIRR")
  String? customerIRR;

  @JsonKey(name: "installmentDetails")
  List<RepaymentScheduleDetail> repaymentScheduleDetails;

  Data({
    this.totalAmount,
    this.bankIRR,
    this.customerIRR,
    this.repaymentScheduleDetails = const [],
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class RepaymentScheduleDetail {
  @JsonKey(name: "installmentNo")
  int installmentNo;
  @JsonKey(name: "installmentDate")
  String installmentDate;
  @JsonKey(name: "installmentAmount")
  double installmentAmount;
  @JsonKey(name: "minimumInstallmentAmount")
  double? minimumInstallmentAmount;
  @JsonKey(name: "valid")
  bool? valid;

  RepaymentScheduleDetail({
    required this.installmentNo,
    required this.installmentDate,
    required this.installmentAmount,
    this.minimumInstallmentAmount,
    this.valid,
  });

  factory RepaymentScheduleDetail.fromJson(Map<String, dynamic> json) =>
      _$RepaymentScheduleDetailFromJson(json);

  Map<String, dynamic> toJson() => _$RepaymentScheduleDetailToJson(this);
}
