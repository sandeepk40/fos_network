import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "cpv_wavier_resp.g.dart";

@JsonSerializable()
class CpvWavierResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  ResponseData data;

  CpvWavierResponse(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory CpvWavierResponse.fromJson(Map<String, dynamic> json) =>
      _$CpvWavierResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CpvWavierResponseToJson(this);
}

@JsonSerializable()
class ResponseData {
  @JsonKey(name: "cpvFiIndicator")
  late String? cpvFiIndicator;

  @JsonKey(name: "cpvWavier")
  late bool? cpvWavier;

  ResponseData({required this.cpvFiIndicator, required this.cpvWavier});

  factory ResponseData.fromJson(Map<String, dynamic> json) =>
      _$ResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseDataToJson(this);
}
