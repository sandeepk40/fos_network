import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "location_resp.g.dart";

@JsonSerializable()
class LocationResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  LocationResponse({required this.status, this.errorCode = "", this.errorResponse});

  factory LocationResponse.fromJson(Map<String, dynamic> json) =>
      _$LocationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LocationResponseToJson(this);
}
