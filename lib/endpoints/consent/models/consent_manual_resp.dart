import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "consent_manual_resp.g.dart";

@JsonSerializable()
class ConsentManualResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final ResponseData? data;

  ConsentManualResp({required this.status, this.errorResponse, this.data});

  factory ConsentManualResp.fromJson(Map<String, dynamic> json) =>
      _$ConsentManualRespFromJson(json);

  Map<String, dynamic> toJson() => _$ConsentManualRespToJson(this);
}

@JsonSerializable()
class ResponseData {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "message")
  final String message;

  ResponseData({required this.title, required this.message});

  factory ResponseData.fromJson(Map<String, dynamic> json) =>
      _$ResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseDataToJson(this);
}
