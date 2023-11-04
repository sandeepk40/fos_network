import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "delete_customer_resp.g.dart";

@JsonSerializable()
class DeleteCustomerResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  String? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DeleteCustomerResp({required this.status, this.data, this.errorResponse});

  factory DeleteCustomerResp.fromJson(Map<String, dynamic> json) =>
      _$DeleteCustomerRespFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteCustomerRespToJson(this);
}
