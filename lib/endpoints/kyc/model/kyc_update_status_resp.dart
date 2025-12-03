import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";
part "kyc_update_status_resp.g.dart";

@JsonSerializable()
class KycUpdateStatusResp {
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;
  @JsonKey(name: "data")
  Data? data;
  KycUpdateStatusResp({required this.status, this.data, this.errorResponse});
  factory KycUpdateStatusResp.fromJson(Map<String, dynamic> json) =>
      _$KycUpdateStatusRespFromJson(json);
  Map<String, dynamic> toJson() => _$KycUpdateStatusRespToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "status")
  String? status;
  Data({
    required this.message,
    required this.status,
  });
  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}
