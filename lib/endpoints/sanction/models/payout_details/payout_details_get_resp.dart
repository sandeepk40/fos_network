import "package:json_annotation/json_annotation.dart";
import "../../../common/error_response.dart";
import "../../../leads/models/lead_resp.dart";

part "payout_details_get_resp.g.dart";

@JsonSerializable()
class PayoutDetailsGetResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late PayoutData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  PayoutDetailsGetResp({required this.status, this.data, this.errorResponse});

  factory PayoutDetailsGetResp.fromJson(Map<String, dynamic> json) =>
      _$PayoutDetailsGetRespFromJson(json);

  Map<String, dynamic> toJson() => _$PayoutDetailsGetRespToJson(this);
}

@JsonSerializable()
class PayoutData {
  PayoutData({
    required this.primaryPayoutData,
  });

  @JsonKey(name: "primaryPayout")
  final PrimaryPayoutData? primaryPayoutData;

  factory PayoutData.fromJson(Map<String, dynamic> json) =>
      _$PayoutDataFromJson(json);

  Map<String, dynamic> toJson() => _$PayoutDataToJson(this);
}

@JsonSerializable()
class PrimaryPayoutData {
  PrimaryPayoutData({
    required this.type,
    required this.code,
    required this.payoutAmount,
    required this.salesmanPayout,
    required this.dealerPayout,
    required this.totalPayout,
    required this.netPayout,

  });

  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "code")
  final String? code;
  @JsonKey(name: "payoutAmount")
  final String? payoutAmount;
  @JsonKey(name: "salesmanPayout")
  final List<SalesmanPayout>? salesmanPayout;
  @JsonKey(name: "dealerPayout")
  ///TODO:SUSHMITA need to check datatype
  final String? dealerPayout;
  @JsonKey(name: "totalPayout")
  final String? totalPayout;
  @JsonKey(name: "netPayout")
  final String? netPayout;

  factory PrimaryPayoutData.fromJson(Map<String, dynamic> json) =>
      _$PrimaryPayoutDataFromJson(json);

  Map<String, dynamic> toJson() => _$PrimaryPayoutDataToJson(this);
}