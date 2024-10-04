import "package:json_annotation/json_annotation.dart";
import '../../../../common/error_response.dart';
import '../../../../leads/models/lead_resp.dart';

part "broker_payout_details_get_resp.g.dart";

@JsonSerializable()
class BrokerPayoutDetailsGetResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "entityCode")
  late String entityCode;

  @JsonKey(name: "name")
  late String name;

  @JsonKey(name: "branchCode")
  late String branchCode;

  @JsonKey(name: "branchName")
  late String branchName;

  @JsonKey(name: "payoutType")
  late String payoutType;

  @JsonKey(name: "payout")
  late int payout;

  BrokerPayoutDetailsGetResp({
    required this.entityCode,
    required this.name,
    required this.branchCode,
    required this.branchName,
    required this.payoutType,
    required this.payout,
  });

  factory BrokerPayoutDetailsGetResp.fromJson(Map<String, dynamic> json) =>
      _$BrokerPayoutDetailsGetRespFromJson(json);

  Map<String, dynamic> toJson() => _$BrokerPayoutDetailsGetRespToJson(this);
}
