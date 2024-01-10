import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "deviations_and_conditions_response.g.dart";

@JsonSerializable()
class DeviationsAndCondtionsResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DeviationsAndCondtionsResponse(
      {required this.status, this.errorCode = "", this.errorResponse});

  factory DeviationsAndCondtionsResponse.fromJson(Map<String, dynamic> json) =>
      _$DeviationsAndCondtionsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationsAndCondtionsResponseToJson(this);
}
