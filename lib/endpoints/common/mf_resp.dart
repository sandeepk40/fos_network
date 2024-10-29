import "package:json_annotation/json_annotation.dart";

import "error_response.dart";

part "mf_resp.g.dart";

@JsonSerializable()
class MfResponse {
  @JsonKey(name: "status")
  final String? status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  MfResponse({this.status, this.errorResponse});

  factory MfResponse.fromJson(Map<String, dynamic> json) =>
      _$MfResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfResponseToJson(this);
}
