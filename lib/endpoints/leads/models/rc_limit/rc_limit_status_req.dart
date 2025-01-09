import "package:json_annotation/json_annotation.dart";

part "rc_limit_status_req.g.dart";

@JsonSerializable()
class RCLimitStatusRequest {
  @JsonKey(name: "dealerCode")
  final String dealerCode;
  @JsonKey(name: "isVerifiedRCLimit")
  final bool isVerifiedRCLimit;

  RCLimitStatusRequest({
    required this.dealerCode,
    required this.isVerifiedRCLimit,
  });

  factory RCLimitStatusRequest.fromJson(Map<String, dynamic> json) =>
      _$RCLimitStatusRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RCLimitStatusRequestToJson(this);
}
