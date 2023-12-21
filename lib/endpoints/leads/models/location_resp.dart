import "dart:convert";
import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "location_resp.g.dart";

@JsonSerializable()
class LocationResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;


  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  LocationResp({required this.status, this.errorCode = "", this.errorResponse});

  factory LocationResp.fromJson(Map<String, dynamic> json) =>
      _$LocationRespFromJson(json);

  Map<String, dynamic> toJson() => _$LocationRespToJson(this);

}
