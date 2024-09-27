import "package:json_annotation/json_annotation.dart";

part "existing_customer_check_save_resp.g.dart";

@JsonSerializable()
class ExistingCustomerCheckSaveResp {
  @JsonKey(name: "status")
  late String status;

  ExistingCustomerCheckSaveResp({required this.status});

  factory ExistingCustomerCheckSaveResp.fromJson(Map<String, dynamic> json) =>
      _$ExistingCustomerCheckSaveRespFromJson(json);

  Map<String, dynamic> toJson() => _$ExistingCustomerCheckSaveRespToJson(this);
}
