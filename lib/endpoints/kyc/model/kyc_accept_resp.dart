import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "kyc_accept_resp.g.dart";

@JsonSerializable()
class KycAcceptResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  String? data;

  KycAcceptResp({required this.status, this.data, this.errorResponse});

  factory KycAcceptResp.fromJson(Map<String, dynamic> json) =>
      _$KycAcceptRespFromJson(json);

  Map<String, dynamic> toJson() => _$KycAcceptRespToJson(this);
}
