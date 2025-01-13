import "package:json_annotation/json_annotation.dart";
part "account_aggregator_req.g.dart";

@JsonSerializable()
class AccountAggregatorReq{
  @JsonKey(name: "userId")
  final String userId;
  @JsonKey(name: "customerId")
  final String customerId;
  @JsonKey(name: "loanApplicationId")
  final String loanApplicationId;
  @JsonKey(name: "applicationId")
  final String applicationId;
  @JsonKey(name: "bankName")
  final String bankName;
  @JsonKey(name: "language")
  final String language;
  @JsonKey(name: "fipId")
  final String fipId;
  @JsonKey(name: "institutionId")
  final String institutionId;

  AccountAggregatorReq({
    required this.userId,
    required this.customerId,
    required this.loanApplicationId,
    required this.applicationId,
    required this.bankName,
    required this.language,
    required this.fipId,
    required this.institutionId
  });

  factory AccountAggregatorReq.fromJson(Map<String, dynamic> json) =>
      _$AccountAggregatorReqFromJson(json);

  Map<String, dynamic> toJson() => _$AccountAggregatorReqToJson(this);
}