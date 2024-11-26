import "package:json_annotation/json_annotation.dart";
part "hard_valuation_request.g.dart";

@JsonSerializable()
class HardValuationRequest {
  @JsonKey(name: "leadId")
  final String leadId;

  @JsonKey(name: "applicationId")
  final String applicationId;

  @JsonKey(name: "customerId")
  final String customerId;

  @JsonKey(name: "applicantId")
  final String applicantId;

  @JsonKey(name: "customerType")
  final String customerType;

  HardValuationRequest(
      {required this.leadId,
      required this.applicationId,
      required this.customerId,
      required this.applicantId,
      required this.customerType});

  Map<String, dynamic> toJson() => _$HardValuationRequestToJson(this);
}
