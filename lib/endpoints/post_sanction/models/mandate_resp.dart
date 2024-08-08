import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "mandate_resp.g.dart";

@JsonSerializable()
class MandateResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late DataResponse? data;

  MandateResp({required this.status, required this.data, this.errorResponse});

  factory MandateResp.fromJson(Map<String, dynamic> json) =>
      _$MandateRespFromJson(json);

  Map<String, dynamic> toJson() => _$MandateRespToJson(this);
}

@JsonSerializable()
class DataResponse {
  @JsonKey(name: "message")
  final String message;
  @JsonKey(name: "message")

  DataResponse({required this.message});

  factory DataResponse.fromJson(Map<String, dynamic> json) =>
      _$DataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DataResponseToJson(this);
}
