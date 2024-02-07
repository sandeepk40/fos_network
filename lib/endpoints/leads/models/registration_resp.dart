import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "registration_resp.g.dart";

@JsonSerializable()
class RegistrationResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  RegistrationResp(
      {required this.status, this.errorCode = "", this.errorResponse});

  factory RegistrationResp.fromJson(Map<String, dynamic> json) =>
      _$RegistrationRespFromJson(json);

  Map<String, dynamic> toJson() => _$RegistrationRespToJson(this);
}
