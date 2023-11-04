import "package:json_annotation/json_annotation.dart";

part "sanction_check_api_req.g.dart";

@JsonSerializable()
class SanctionCheckDetailsReq {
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
      other is SanctionCheckDetailsReq &&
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

  SanctionCheckDetailsReq(
      {required this.leadId,
      required this.applicationId,
      required this.customerId,
      required this.customerType});

  factory SanctionCheckDetailsReq.fromJson(Map<String, dynamic> json) =>
      _$SanctionCheckDetailsReqFromJson(json);

  Map<String, dynamic> toJson() => _$SanctionCheckDetailsReqToJson(this);
}
