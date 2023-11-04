import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "create_customer_resp.g.dart";

@JsonSerializable()
class CreateCustomerResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  CreateCustomerResp({required this.status, this.errorResponse});

  factory CreateCustomerResp.fromJson(Map<String, dynamic> json) =>
      _$CreateCustomerRespFromJson(json);

  Map<String, dynamic> toJson() => _$CreateCustomerRespToJson(this);
}
