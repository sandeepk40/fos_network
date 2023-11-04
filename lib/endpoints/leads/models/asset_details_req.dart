import "package:json_annotation/json_annotation.dart";

part "asset_details_req.g.dart";

@JsonSerializable()
class AssetDetailsReq {
  @JsonKey(name: "assetCode")
  late String assetCode;

  @JsonKey(name: "assetCost")
  late String assetCost;

  @JsonKey(name: "assetUsage")
  late String assetUsage;

  @JsonKey(name: "manufacturingYear")
  late String manufacturingYear;

  @JsonKey(name: "dealerCode")
  late String dealerCode;

  @JsonKey(name: "dealerLocation")
  late String dealerLocation;

  @JsonKey(name: "addOnProducts")
  final List<AddOnProducts> addOnProducts;

  AssetDetailsReq({
    required this.assetCode,
    required this.assetCost,
    required this.assetUsage,
    required this.manufacturingYear,
    required this.dealerCode,
    required this.dealerLocation,
    required this.addOnProducts,
  });

  factory AssetDetailsReq.fromJson(Map<String, dynamic> json) =>
      _$AssetDetailsReqFromJson(json);

  Map<String, dynamic> toJson() => _$AssetDetailsReqToJson(this);
}

@JsonSerializable()
class AddOnProducts {
  @JsonKey(name: "instrumentType")
  late String instrumentType;

  @JsonKey(name: "instrumentFinanceAmount")
  late String instrumentFinanceAmount;

  @JsonKey(name: "instrumentCost")
  late String instrumentCost;

  AddOnProducts(
      {required this.instrumentType,
      required this.instrumentFinanceAmount,
      required this.instrumentCost});

  factory AddOnProducts.fromJson(Map<String, dynamic> json) =>
      _$AddOnProductsFromJson(json);

  Map<String, dynamic> toJson() => _$AddOnProductsToJson(this);
}
