import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "asset_update_res.g.dart";

@JsonSerializable()
class AssetUpdateRes {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  AssetUpdateRes({
    required this.status,
    this.errorResponse,
  });

  factory AssetUpdateRes.fromJson(Map<String, dynamic> json) =>
      _$AssetUpdateResFromJson(json);

  Map<String, dynamic> toJson() => _$AssetUpdateResToJson(this);
}
