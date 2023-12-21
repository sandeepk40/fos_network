import "package:json_annotation/json_annotation.dart";

part "selected_matches_request.g.dart";

@JsonSerializable()
class SelectedMatchesRequest {
  @JsonKey(name: "selectedCustomerMatches")
  final List<String> selectedCustomerMatches;

  @JsonKey(name: "comment")
  final String comment;

  SelectedMatchesRequest(
      {required this.selectedCustomerMatches, required this.comment});

  factory SelectedMatchesRequest.fromJson(Map<String, dynamic> json) =>
      _$SelectedMatchesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SelectedMatchesRequestToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SelectedMatchesRequest &&
          runtimeType == other.runtimeType &&
          selectedCustomerMatches == other.selectedCustomerMatches;

  @override
  int get hashCode => selectedCustomerMatches.hashCode;
}
