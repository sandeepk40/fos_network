import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "consent_link_resp.g.dart";

@JsonSerializable()
class ConsentLinkResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final String? data;

  ConsentLinkResp({required this.status, this.errorResponse, this.data});

  factory ConsentLinkResp.fromJson(Map<String, dynamic> json) =>
      _$ConsentLinkRespFromJson(json);

  Map<String, dynamic> toJson() => _$ConsentLinkRespToJson(this);
}
