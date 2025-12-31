import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";
part "initiate_valuation_resp.g.dart";

@JsonSerializable()
class InitiateValuationResponse {
  @JsonKey(name: "status")
  late String? status;
  @JsonKey(name: "data")
  InitiateResponseData? data;
  @JsonKey(name: "errorCode")
  late String? errorCode;
  @JsonKey(name: "errorMessages")
  late ErrorResponse? errorResponse;

  InitiateValuationResponse(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory InitiateValuationResponse.fromJson(Map<String, dynamic> json) =>
      _$InitiateValuationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$InitiateValuationResponseToJson(this);
}

@JsonSerializable()
class InitiateResponseData {
  @JsonKey(name: "message")
  late String? message;

  @JsonKey(name: "requestNo")
  late String? requestNo;

  InitiateResponseData({required this.message, required this.requestNo});

  factory InitiateResponseData.fromJson(Map<String, dynamic> json) =>
      _$InitiateResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$InitiateResponseDataToJson(this);
}
