import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "rc_limit_status_resp.g.dart";

@JsonSerializable()
class RCLimitStatusResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final RCLimitData? rcLimitData;

  @JsonKey(name: "errorCode")
  String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  RCLimitStatusResponse(
      {required this.status,
      this.rcLimitData,
      this.errorCode = "",
      this.errorResponse});

  factory RCLimitStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$RCLimitStatusResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RCLimitStatusResponseToJson(this);
}

@JsonSerializable()
class RCLimitData {
  @JsonKey(name: "amount")
  final String? limitAmount;

  @JsonKey(name: "count")
  final String? limitCount;

  @JsonKey(name: "agingDays")
  final String? limitDays;

  @JsonKey(name: "rcPending")
  final String? utilisationCount;

  @JsonKey(name: "rcAmtPending")
  final String? utilisationAmount;

  @JsonKey(name: "maxAllowableLmtDys")
  final String? utilisationDays;

  @JsonKey(name: "dealerCode")
  final String? dealerCode;

  @JsonKey(name: "dealerEndDate")
  final String? dealerEndDate;

  @JsonKey(name: "noOfBusiDone")
  final String? noOfBusiDone;

  @JsonKey(name: "rcUpdated")
  final String? rcUpdated;

  RCLimitData(
      {this.dealerCode,
      this.dealerEndDate,
      this.limitAmount,
      this.limitCount,
      this.limitDays,
      this.noOfBusiDone,
      this.utilisationAmount,
      this.utilisationCount,
      this.utilisationDays,
      this.rcUpdated});

  factory RCLimitData.fromJson(Map<String, dynamic> json) =>
      _$RCLimitDataFromJson(json);

  Map<String, dynamic> toJson() => _$RCLimitDataToJson(this);
}
