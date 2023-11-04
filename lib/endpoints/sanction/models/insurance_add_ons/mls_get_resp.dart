import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";
import "mls_req.dart";

part "mls_get_resp.g.dart";

@JsonSerializable()
class MlsGetResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late MlsReq? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  MlsGetResp({required this.status, this.data, this.errorResponse});

  factory MlsGetResp.fromJson(Map<String, dynamic> json) =>
      _$MlsGetRespFromJson(json);

  Map<String, dynamic> toJson() => _$MlsGetRespToJson(this);
}
