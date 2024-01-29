import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "kyc_resp.g.dart";

@JsonSerializable()
class KYCResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late String? data;

  KYCResp({required this.status, this.errorResponse, required this.data});

  factory KYCResp.fromJson(Map<String, dynamic> json) =>
      _$KYCRespFromJson(json);

  Map<String, dynamic> toJson() => _$KYCRespToJson(this);
}
