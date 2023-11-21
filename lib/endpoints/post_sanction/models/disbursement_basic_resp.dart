import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "disbursement_basic_resp.g.dart";

@JsonSerializable()
class DisbursementBasicResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late String data;

  DisbursementBasicResp(
      {required this.status, this.errorResponse, this.data = ""});

  factory DisbursementBasicResp.fromJson(Map<String, dynamic> json) =>
      _$DisbursementBasicRespFromJson(json);

  Map<String, dynamic> toJson() => _$DisbursementBasicRespToJson(this);
}
