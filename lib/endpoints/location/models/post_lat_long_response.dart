import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "post_lat_long_response.g.dart";

@JsonSerializable()
class PostLatLongResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late String? data;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  PostLatLongResponse({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory PostLatLongResponse.fromJson(Map<String, dynamic> json) =>
      _$PostLatLongResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PostLatLongResponseToJson(this);
}
