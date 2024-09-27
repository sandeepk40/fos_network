import "package:json_annotation/json_annotation.dart";

part "existing_customer_result_req.g.dart";

@JsonSerializable()
class ExistingCustomerResultReq {
  @JsonKey(name: "mobileNumber")
  late String? mobileNumber;

  ExistingCustomerResultReq({required this.mobileNumber});

  factory ExistingCustomerResultReq.fromJson(Map<String, dynamic> json) =>
      _$ExistingCustomerResultReqFromJson(json);

  Map<String, dynamic> toJson() => _$ExistingCustomerResultReqToJson(this);
}


