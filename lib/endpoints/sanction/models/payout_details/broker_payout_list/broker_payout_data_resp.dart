import "package:json_annotation/json_annotation.dart";

import "../../../../common/error_response.dart";
import "broker_model.dart";

part 'broker_payout_data_resp.g.dart';

@JsonSerializable()
class BrokerPayoutDataResp {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;
  @JsonKey(name: "data")
  List<BrokerModel>? brokers;

  BrokerPayoutDataResp({
    required this.status,
    required this.brokers,
    this.errorResponse,
  });

  factory BrokerPayoutDataResp.fromJson(Map<String, dynamic> json) =>
      _$BrokerPayoutDataRespFromJson(json);

  Map<String, dynamic> toJson() => _$BrokerPayoutDataRespToJson(this);
}
