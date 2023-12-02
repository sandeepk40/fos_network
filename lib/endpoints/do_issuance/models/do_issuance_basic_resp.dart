import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part 'do_issuance_basic_resp.g.dart';

@JsonSerializable()
class DoIssuanceBasicResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late String data;

  DoIssuanceBasicResp(
      {required this.status, this.errorResponse, this.data = ""});

  factory DoIssuanceBasicResp.fromJson(Map<String, dynamic> json) =>
      _$DoIssuanceBasicRespFromJson(json);

  Map<String, dynamic> toJson() => _$DoIssuanceBasicRespToJson(this);
}
