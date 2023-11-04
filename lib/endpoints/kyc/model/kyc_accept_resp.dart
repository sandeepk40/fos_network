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
  KycAcceptData? data;

  KycAcceptResp({required this.status, this.data, this.errorResponse});

  factory KycAcceptResp.fromJson(Map<String, dynamic> json) =>
      _$KycAcceptRespFromJson(json);

  Map<String, dynamic> toJson() => _$KycAcceptRespToJson(this);
}

@JsonSerializable()
class KycAcceptData {
  @JsonKey(name: "status")
  final String status;

  KycAcceptData(this.status);

  factory KycAcceptData.fromJson(Map<String, dynamic> json) =>
      _$KycAcceptDataFromJson(json);

  Map<String, dynamic> toJson() => _$KycAcceptDataToJson(this);
}
