import "package:json_annotation/json_annotation.dart";
import '../../../../common/error_response.dart';
import '../../../../leads/models/lead_resp.dart';
part "dealer_payout_details_get_resp.g.dart";

@JsonSerializable()
class DealerPayoutDetailsGetResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  PayoutData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DealerPayoutDetailsGetResp(
      {required this.status, this.data, this.errorResponse});

  factory DealerPayoutDetailsGetResp.fromJson(Map<String, dynamic> json) =>
      _$DealerPayoutDetailsGetRespFromJson(json);

  Map<String, dynamic> toJson() => _$DealerPayoutDetailsGetRespToJson(this);
}

@JsonSerializable()
class PayoutData {
  PayoutData({
    required this.primaryPayout,
    required this.secondaryPayout,
  });

  @JsonKey(name: "primaryPayout")
  final PayoutDetailsData? primaryPayout;

  @JsonKey(name: "secondaryPayout")
  final PayoutDetailsData? secondaryPayout;

  factory PayoutData.fromJson(Map<String, dynamic> json) =>
      _$PayoutDataFromJson(json);

  Map<String, dynamic> toJson() => _$PayoutDataToJson(this);
}

@JsonSerializable()
class PayoutDetailsData {
  PayoutDetailsData({
    required this.type,
    required this.name,
    required this.code,
    required this.payoutAmount,
    this.ploughBack,
    this.docId,
    this.dmsId,
    this.gcpId,
    this.netPayoutPloughBack,
    required this.salesmanPayout,
    required this.dealerPayout,
    required this.totalPayout,
    required this.netPayout,
  });

  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "code")
  final String? code;
  @JsonKey(name: "payoutAmount")
  final int? payoutAmount;
  @JsonKey(name: "ploughBack")
  final int? ploughBack;

  @JsonKey(name: "docId")
  final String? docId;
  @JsonKey(name: "dmsId")
  final String? dmsId;
  @JsonKey(name: "gcpId")
  final String? gcpId;
  @JsonKey(name: "netPayoutPloughBack")
  final int? netPayoutPloughBack;
  @JsonKey(name: "salesmanPayout")
  final List<Salesman>? salesmanPayout;
  @JsonKey(name: "dealerPayout")
  final List<DealerPayout>? dealerPayout;
  @JsonKey(name: "totalPayout")
  final int? totalPayout;
  @JsonKey(name: "netPayout")
  final int? netPayout;

  factory PayoutDetailsData.fromJson(Map<String, dynamic> json) =>
      _$PayoutDetailsDataFromJson(json);

  Map<String, dynamic> toJson() => _$PayoutDetailsDataToJson(this);
}

@JsonSerializable()
class DealerPayout {
  @JsonKey(name: "dealerCode")
  final String dealerCode;

  @JsonKey(name: "dealerLocationCode")
  final int dealerLocationCode;

  @JsonKey(name: "salesmanCappingAmt")
  final String salesmanCappingAmt;

  @JsonKey(name: "name")
  final String name;

  DealerPayout(
      {required this.dealerCode,
      required this.dealerLocationCode,
      required this.salesmanCappingAmt,
      required this.name});

  factory DealerPayout.fromJson(Map<String, dynamic> json) =>
      _$DealerPayoutFromJson(json);

  Map<String, dynamic> toJson() => _$DealerPayoutToJson(this);
}
