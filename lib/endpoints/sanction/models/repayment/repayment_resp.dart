import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "repayment_resp.g.dart";

@JsonSerializable()
class RepaymentResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late RepaymentTableData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  RepaymentResp({required this.status, this.errorResponse, this.data});

  factory RepaymentResp.fromJson(Map<String, dynamic> json) =>
      _$RepaymentRespFromJson(json);

  Map<String, dynamic> toJson() => _$RepaymentRespToJson(this);
}

@JsonSerializable()
class RepaymentTableData {
  @JsonKey(name: "totalAmount")
  final double totalAmount;

  @JsonKey(name: "repaymentData")
  final List<RepaymentData> repaymentData;

  RepaymentTableData({required this.totalAmount, required this.repaymentData});

  factory RepaymentTableData.fromJson(Map<String, dynamic> json) =>
      _$RepaymentTableDataFromJson(json);

  Map<String, dynamic> toJson() => _$RepaymentTableDataToJson(this);
}

@JsonSerializable()
class RepaymentData {
  @JsonKey(name: "instalmentNo")
  final String instalmentNo;

  @JsonKey(name: "instalmentDate")
  final String instalmentDate;

  @JsonKey(name: "instalmentAmount")
  final double instalmentAmount;

  RepaymentData(
      {required this.instalmentNo,
      required this.instalmentDate,
      required this.instalmentAmount});

  factory RepaymentData.fromJson(Map<String, dynamic> json) =>
      _$RepaymentDataFromJson(json);

  Map<String, dynamic> toJson() => _$RepaymentDataToJson(this);
}
