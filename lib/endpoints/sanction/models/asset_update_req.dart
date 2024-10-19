import "package:json_annotation/json_annotation.dart";

part "asset_update_req.g.dart";

@JsonSerializable()
class AssetUpdateReq {
  @JsonKey(name: "dealerSubvention")
  final String dealerSubvention;

  @JsonKey(name: "creditDays")
  final int creditDays;

  AssetUpdateReq({
    required this.dealerSubvention,
    required this.creditDays,
  });

  factory AssetUpdateReq.fromJson(Map<String, dynamic> json) =>
      _$AssetUpdateReqFromJson(json);

  Map<String, dynamic> toJson() => _$AssetUpdateReqToJson(this);

  @override
  String toString() => toJson().toString();
}
