import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
part "account_aggregator_response.g.dart";
@JsonSerializable()
class AccountAggregatorResponse{
  @JsonKey(name: "success")
  bool? success;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "transactionId")
  String? transactionId;
  @JsonKey(name: "url")
  String? url;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  AccountAggregatorResponse({required this.success, this.transactionId, this.url, this.status, this.errorResponse});

  factory AccountAggregatorResponse.fromJson(Map<String, dynamic> json) =>
      _$AccountAggregatorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AccountAggregatorResponseToJson(this);
}