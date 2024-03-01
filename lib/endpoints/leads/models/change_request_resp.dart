import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "change_request_resp.g.dart";

@JsonSerializable()
class ChangeRequestResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  final OfferDetailsResp? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ChangeRequestResp({
    this.data,
    required this.status,
    this.errorResponse,
  });

  factory ChangeRequestResp.fromJson(Map<String, dynamic> json) =>
      _$ChangeRequestRespFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeRequestRespToJson(this);
}

@JsonSerializable()
class OfferDetailsResp {
  @JsonKey(name: "offerId")
  final String offerId;

  @JsonKey(name: "amountSanctioned")
  final double amountSanctioned;

  @JsonKey(name: "availUpto")
  final double availUpto;

  @JsonKey(name: "rate")
  final double rate;

  @JsonKey(name: "tenure")
  final int tenure;

  @JsonKey(name: "ltv")
  final double ltv;

  @JsonKey(name: "instalment")
  final double instalment;

  @JsonKey(name: "processingFee")
  final double processingFee;

  @JsonKey(name: "documentationCharges")
  final double documentationCharges;

  @JsonKey(name: "sanctionAmountMaxCap")
  late double? sanctionAmountMaxCap;

  @JsonKey(name: "sanctionAmountMinCap")
  late double? sanctionAmountMinCap;

  @JsonKey(name: "serviceCharges", defaultValue: 0)
  final double serviceCharges;

  @JsonKey(name: "stampDutyFee")
  final double stampDutyFee;

  OfferDetailsResp({
    required this.offerId,
    required this.amountSanctioned,
    required this.sanctionAmountMaxCap,
    required this.sanctionAmountMinCap,
    required this.availUpto,
    required this.rate,
    required this.ltv,
    required this.tenure,
    required this.instalment,
    required this.processingFee,
    required this.documentationCharges,
    required this.stampDutyFee,
    required this.serviceCharges,
  });

  factory OfferDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$OfferDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$OfferDetailsRespToJson(this);
}
