import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "logout_resp.g.dart";

@JsonSerializable()
class LogoutResp {
  @JsonKey(name: "status")
  late String? status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late String data;

  LogoutResp({required this.status, this.errorResponse, this.data = ""});

  factory LogoutResp.fromJson(Map<String, dynamic> json) =>
      _$LogoutRespFromJson(json);

  Map<String, dynamic> toJson() => _$LogoutRespToJson(this);
}
