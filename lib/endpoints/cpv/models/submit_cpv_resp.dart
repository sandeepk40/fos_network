import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
part "submit_cpv_resp.g.dart";

@JsonSerializable()
class SubmitCpvResp {
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SubmitCpvResp({
    required this.status,
    this.errorResponse,
  });

  factory SubmitCpvResp.fromJson(Map<String, dynamic> json) =>
      _$SubmitCpvRespFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitCpvRespToJson(this);
}
