import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "mpin_resp.g.dart";

@JsonSerializable()
class MPINResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  MPINResp({required this.status, this.errorResponse});

  factory MPINResp.fromJson(Map<String, dynamic> json) =>
      _$MPINRespFromJson(json);

  Map<String, dynamic> toJson() => _$MPINRespToJson(this);
}
