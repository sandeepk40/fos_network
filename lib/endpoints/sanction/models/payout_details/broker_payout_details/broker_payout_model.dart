import "package:json_annotation/json_annotation.dart";
import "../../../../common/error_response.dart";

part "broker_payout_model.g.dart";

@JsonSerializable()
class BrokerPayoutModel {

  @JsonKey(name: "entityCode")
  late String entityCode;

  @JsonKey(name: "name")
  late String name;

  @JsonKey(name: "branchCode")
  late String branchCode;

  @JsonKey(name: "branchName")
  late String branchName;

  @JsonKey(name: "payoutType", defaultValue: "")
  late String payoutType;

  @JsonKey(name: "payout")
  late double payout;

  BrokerPayoutModel({
    required this.entityCode,
    required this.name,
    required this.branchCode,
    required this.branchName,
    required this.payoutType,
    this.payout = 0.0,
  });

  factory BrokerPayoutModel.fromJson(Map<String, dynamic> json) =>
      _$BrokerPayoutModelFromJson(json);

  Map<String, dynamic> toJson() => _$BrokerPayoutModelToJson(this);
}
