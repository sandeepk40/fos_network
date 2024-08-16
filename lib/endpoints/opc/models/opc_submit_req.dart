import "package:json_annotation/json_annotation.dart";

part "opc_submit_req.g.dart";

@JsonSerializable()
class OPCSubmitReq {
  @JsonKey(name: "userId")
  late String userId;

    @JsonKey(name: "isConsentProvided")
  late String isConsentProvided;

    @JsonKey(name: "latitude")
  late String latitude;

    @JsonKey(name: "longitude")
  late String longitude;

    @JsonKey(name: "sourceIpAddress")
  late String sourceIpAddress;

    @JsonKey(name: "consentVersion")
  late String consentVersion;

  OPCSubmitReq({
    required this.userId,
    required this.isConsentProvided,
    required this.latitude,
    required this.longitude,
    required this.sourceIpAddress,
    required this.consentVersion,
  });

  factory OPCSubmitReq.fromJson(Map<String, dynamic> json) =>
      _$OPCSubmitReqFromJson(json);

  Map<String, dynamic> toJson() => _$OPCSubmitReqToJson(this);
}
