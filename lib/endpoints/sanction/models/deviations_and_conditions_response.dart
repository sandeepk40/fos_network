import "package:json_annotation/json_annotation.dart";

part "deviations_and_conditions_response.g.dart";

@JsonSerializable()
class DeviationsAndCondtionsResponse {
  @JsonKey(name: "status")
  late String status;

  DeviationsAndCondtionsResponse({required this.status});

  factory DeviationsAndCondtionsResponse.fromJson(Map<String, dynamic> json) =>
      _$DeviationsAndCondtionsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationsAndCondtionsResponseToJson(this);
}
