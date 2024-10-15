import "package:json_annotation/json_annotation.dart";

part "payout_details_request.g.dart";

@JsonSerializable()
class PayoutDetailsRequest {
  @JsonKey(name: "dealerPayout")
  late DealerPayoutReqModel? dealerPayout;

  PayoutDetailsRequest({required this.dealerPayout});

  factory PayoutDetailsRequest.fromJson(Map<String, dynamic> json) =>
      _$PayoutDetailsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PayoutDetailsRequestToJson(this);
}

@JsonSerializable()
class DealerPayoutReqModel {
  @JsonKey(name: "payoutType")
  late String? payoutType;
  @JsonKey(name: "payoutSource")
  late String? payoutSource;
  @JsonKey(name: "name")
  late String? name;
  @JsonKey(name: "code")
  late String? code;
  @JsonKey(name: "ploughBack")
  late int? ploughBack;
  @JsonKey(name: "dealerLocationCode")
  late int? dealerLocationCode;
  @JsonKey(name: "salesmanPayout")
  List<SalesmanPayoutReqModel>? salesmanPayout;

  DealerPayoutReqModel(
      {required this.payoutType,
      required this.payoutSource,
      required this.name,
      required this.code,
      required this.ploughBack,
      required this.dealerLocationCode,
      required this.salesmanPayout});

  factory DealerPayoutReqModel.fromJson(Map<String, dynamic> json) =>
      _$DealerPayoutReqModelFromJson(json);

  Map<String, dynamic> toJson() => _$DealerPayoutReqModelToJson(this);
}

@JsonSerializable()
class SalesmanPayoutReqModel {
  @JsonKey(name: "code")
  late String? code;
  @JsonKey(name: "payoutAmount")
  late int? payoutAmount;

  SalesmanPayoutReqModel({this.code, this.payoutAmount});

  factory SalesmanPayoutReqModel.fromJson(Map<String, dynamic> json) =>
      _$SalesmanPayoutReqModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesmanPayoutReqModelToJson(this);
}
