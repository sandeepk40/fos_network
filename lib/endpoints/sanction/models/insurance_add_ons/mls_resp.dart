import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "mls_resp.g.dart";

@JsonSerializable()
class MlsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  MlsResp({required this.status, this.errorResponse});

  factory MlsResp.fromJson(Map<String, dynamic> json) =>
      _$MlsRespFromJson(json);

  Map<String, dynamic> toJson() => _$MlsRespToJson(this);
}
