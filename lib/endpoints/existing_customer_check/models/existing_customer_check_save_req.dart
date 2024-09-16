import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/existing_customer_check/models/existing_customer_result_resp.dart";

part "existing_customer_check_save_req.g.dart";

@JsonSerializable()
class ExistingCustomerCheckSaveRequest {
  @JsonKey(name: "contractType")
  final String? contractType;

  @JsonKey(name: "searchParameterType")
  final String? searchParameterType;

  @JsonKey(name: "searchParameterValue")
  final String? searchParameterValue;

  @JsonKey(name: "leadId")
  final String leadId;

  @JsonKey(name: "persona")
  final String persona;

  @JsonKey(name: "costomerType")
  final String costomerType;

  @JsonKey(name: "eccCustomerDetails")
  final List<CustomerDetails>? eccCustomerDetails;

  ExistingCustomerCheckSaveRequest(
    this.contractType,
    this.searchParameterType,
    this.searchParameterValue,
    this.leadId,
    this.persona,
    this.costomerType,
    this.eccCustomerDetails,
  );

  factory ExistingCustomerCheckSaveRequest.fromJson(
          Map<String, dynamic> json) =>
      _$ExistingCustomerCheckSaveRequestFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ExistingCustomerCheckSaveRequestToJson(this);
}