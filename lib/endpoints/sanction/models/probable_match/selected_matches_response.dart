import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "selected_matches_response.g.dart";

@JsonSerializable()
class SelectedMatchesResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SelectedMatchesResponse({required this.status, this.errorResponse});

  factory SelectedMatchesResponse.fromJson(Map<String, dynamic> json) =>
      _$SelectedMatchesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SelectedMatchesResponseToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SelectedMatchesResponse &&
          runtimeType == other.runtimeType &&
          errorResponse == other.errorResponse &&
          status == other.status;

  @override
  int get hashCode => status.hashCode;
}
