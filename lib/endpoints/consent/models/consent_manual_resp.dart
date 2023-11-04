import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
part "consent_manual_resp.g.dart";

@JsonSerializable()
class ConsentManualResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  ResponseData data;

  ConsentManualResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory ConsentManualResp.fromJson(Map<String, dynamic> json) =>
      _$ConsentManualRespFromJson(json);

  Map<String, dynamic> toJson() => _$ConsentManualRespToJson(this);
}

@JsonSerializable()
class ResponseData {
  @JsonKey(name: "title")
  late String title;

  @JsonKey(name: "message")
  late String message;

  ResponseData({required this.title, required this.message});

  factory ResponseData.fromJson(Map<String, dynamic> json) =>
      _$ResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseDataToJson(this);
}
