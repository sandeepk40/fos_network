import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "verify_mobile_number_resp.g.dart";

@JsonSerializable()
class VerifyMobileNumberResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final ResponseData? data;

  VerifyMobileNumberResp({required this.status, this.errorResponse, this.data});

  factory VerifyMobileNumberResp.fromJson(Map<String, dynamic> json) =>
      _$VerifyMobileNumberRespFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyMobileNumberRespToJson(this);
}


@JsonSerializable()
class ResponseData {
  @JsonKey(name: "status")
  final String status;


  ResponseData({required this.status});

  factory ResponseData.fromJson(Map<String, dynamic> json) =>
      _$ResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseDataToJson(this);
}
