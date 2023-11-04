import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "pan_resp.g.dart";

@JsonSerializable()
class PanResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  PanResp({required this.status, this.errorResponse});

  factory PanResp.fromJson(Map<String, dynamic> json) =>
      _$PanRespFromJson(json);

  Map<String, dynamic> toJson() => _$PanRespToJson(this);
}
