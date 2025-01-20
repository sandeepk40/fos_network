import "package:json_annotation/json_annotation.dart";
import "../../../../common/error_response.dart";
import "broker_payout_model.dart";

part "broker_payout_details_get_resp.g.dart";

@JsonSerializable()
class BrokerPayoutDetailsGetResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  BrokerPayoutModel? data;

  BrokerPayoutDetailsGetResp({
    required this.status,
    required this.data,
    this.errorResponse,
  });

  factory BrokerPayoutDetailsGetResp.fromJson(Map<String, dynamic> json) =>
      _$BrokerPayoutDetailsGetRespFromJson(json);

  Map<String, dynamic> toJson() => _$BrokerPayoutDetailsGetRespToJson(this);
}
