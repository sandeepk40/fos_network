import "package:json_annotation/json_annotation.dart";

part "probable_match_request.g.dart";

@JsonSerializable()
class ProbableMatchRequest {
  @JsonKey(name: "leadId")
  late String leadId;

  @JsonKey(name: "applicationId")
  late String applicationId;

  @JsonKey(name: "customerId")
  late String customerId;

  @JsonKey(name: "customerType")
  late String customerType;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProbableMatchRequest &&
          runtimeType == other.runtimeType &&
          leadId == other.leadId &&
          applicationId == other.applicationId &&
          customerId == other.customerId &&
          customerType == other.customerType;

  @override
  int get hashCode =>
      leadId.hashCode ^
      applicationId.hashCode ^
      customerId.hashCode ^
      customerType.hashCode;

  ProbableMatchRequest(
      {required this.leadId,
      required this.applicationId,
      required this.customerId,
      required this.customerType});
}
