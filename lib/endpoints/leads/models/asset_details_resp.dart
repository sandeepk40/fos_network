import "package:json_annotation/json_annotation.dart";

part "asset_details_resp.g.dart";

@JsonSerializable()
class AssetDetailsResp {
  @JsonKey(name: "status")
  late String status;

  AssetDetailsResp({required this.status});

  factory AssetDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$AssetDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$AssetDetailsRespToJson(this);
}
