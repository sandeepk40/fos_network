import "package:json_annotation/json_annotation.dart";

part "payout_details_request.g.dart";

@JsonSerializable()
class PayoutDetailsRequest {
  @JsonKey(name: "payoutType")
  late String? payoutType;
  @JsonKey(name: "payoutSource")
  late String? payoutSource;
  @JsonKey(name: "name")
  late String? name;
  @JsonKey(name: "code")
  late String? code;
  @JsonKey(name: "payoutAmount")
  late int? payoutAmount;
  @JsonKey(name: "ploughBack")
  late int? ploughBack;
  @JsonKey(name: "salesmanPayout")
  List<SalesmanPayoutReqModel>? salesmanPayout;

  @JsonKey(name: "secondaryPayout")
  PayoutDetailsRequest? secondaryPayoutDetails;

  @JsonKey(name:"docId")
  String? docId;

  PayoutDetailsRequest({
    required this.payoutType,
    required this.payoutSource,
    required this.name,
    required this.code,
    required this.payoutAmount,
    required this.ploughBack,
    required this.salesmanPayout,
    this.secondaryPayoutDetails,
    this.docId
  });

  factory PayoutDetailsRequest.fromJson(Map<String, dynamic> json) =>
      _$PayoutDetailsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PayoutDetailsRequestToJson(this);
}

@JsonSerializable()
class SalesmanPayoutReqModel {
  @JsonKey(name: "code")
  late String? code;
  @JsonKey(name: "name")
  late String? name;
  @JsonKey(name: "payoutAmount")
  late int? payoutAmount;

  SalesmanPayoutReqModel({this.code, this.name, this.payoutAmount});

  factory SalesmanPayoutReqModel.fromJson(Map<String, dynamic> json) =>
      _$SalesmanPayoutReqModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesmanPayoutReqModelToJson(this);
}
