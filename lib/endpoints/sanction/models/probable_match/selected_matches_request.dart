import "package:json_annotation/json_annotation.dart";

part "selected_matches_request.g.dart";

@JsonSerializable(explicitToJson: true)
class SelectedMatchesRequest {
  @JsonKey(name: "applicationId")
  String applicationId;

  @JsonKey(name: "customerId")
  String customerId;

  @JsonKey(name: "posidexRequest")
  PosidexRequest posidexRequest;

  SelectedMatchesRequest(
      {required this.applicationId,
      required this.customerId,
      required this.posidexRequest});

  factory SelectedMatchesRequest.fromJson(Map<String, dynamic> json) =>
      _$SelectedMatchesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SelectedMatchesRequestToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SelectedMatchesRequest &&
          runtimeType == other.runtimeType &&
          applicationId == other.applicationId &&
          customerId == other.customerId;

  @override
  int get hashCode => posidexRequest.hashCode;
}

@JsonSerializable()
class PosidexRequest {
  @JsonKey(name: "selectedCustomerMatches")
  final List<String> selectedCustomerMatches;

  @JsonKey(name: "comment")
  final String comment;

  @JsonKey(name: "matchType")
  final String matchType;

  PosidexRequest(
      {required this.selectedCustomerMatches,
      required this.comment,
      required this.matchType});

  factory PosidexRequest.fromJson(Map<String, dynamic> json) =>
      _$PosidexRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PosidexRequestToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PosidexRequest &&
          runtimeType == other.runtimeType &&
          selectedCustomerMatches == other.selectedCustomerMatches &&
          matchType == other.matchType &&
          comment == other.comment;

  @override
  int get hashCode => selectedCustomerMatches.hashCode;
}
