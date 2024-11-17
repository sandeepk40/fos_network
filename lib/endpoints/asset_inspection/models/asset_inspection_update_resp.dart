import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "asset_inspection_update_resp.g.dart";

@JsonSerializable()
class AssetInspectionUpdateResp {
  @JsonKey(name: "status")
  final String? status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  AssetInspectionUpdateResp({this.status, this.errorResponse});

  factory AssetInspectionUpdateResp.fromJson(Map<String, dynamic> json) =>
      _$AssetInspectionUpdateRespFromJson(json);

  Map<String, dynamic> toJson() => _$AssetInspectionUpdateRespToJson(this);
}