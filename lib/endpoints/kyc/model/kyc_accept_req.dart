import "package:json_annotation/json_annotation.dart";

part "kyc_accept_req.g.dart";

@JsonSerializable()
class KycAcceptReq {
  @JsonKey(name: "mobileNumber")
  late String mobileNumber;

  KycAcceptReq({
    required this.mobileNumber,
  });

  factory KycAcceptReq.fromJson(Map<String, dynamic> json) =>
      _$KycAcceptReqFromJson(json);

  Map<String, dynamic> toJson() => _$KycAcceptReqToJson(this);
}
