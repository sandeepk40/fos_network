import "package:json_annotation/json_annotation.dart";

part "rc_limit_status_req.g.dart";

@JsonSerializable()
class RCLimitStatusRequest {
  @JsonKey(name: "dealer_code")
  final String dealerCode;

  RCLimitStatusRequest({
    required this.dealerCode,
  });

  factory RCLimitStatusRequest.fromJson(Map<String, dynamic> json) =>
      _$RCLimitStatusRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RCLimitStatusRequestToJson(this);
}
