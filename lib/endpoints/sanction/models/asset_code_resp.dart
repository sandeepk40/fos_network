import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
part "asset_code_resp.g.dart";
@JsonSerializable()
class AssetCodeResponse{
  @JsonKey(name: "success")
  bool? success;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "assetCodes")
  List<String>? assetCodes;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  AssetCodeResponse({required this.success, this.assetCodes, this.status, this.errorResponse});

  factory AssetCodeResponse.fromJson(Map<String, dynamic> json) =>
      _$AssetCodeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AssetCodeResponseToJson(this);
}