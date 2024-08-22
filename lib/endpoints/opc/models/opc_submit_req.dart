import "package:json_annotation/json_annotation.dart";

part "opc_submit_req.g.dart";

@JsonSerializable()
class OPCSubmitReq {
  @JsonKey(name: "userId")
  late String userId;

  @JsonKey(name: "isConsentProvided")
  late bool isConsentProvided;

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

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OPCSubmitReq &&
          runtimeType == other.runtimeType &&
          userId == other.userId &&
          isConsentProvided == other.isConsentProvided &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          sourceIpAddress == other.sourceIpAddress &&
          consentVersion == other.consentVersion;

  @override
  int get hashCode =>
      userId.hashCode ^
      isConsentProvided.hashCode ^
      latitude.hashCode ^
      longitude.hashCode ^
      sourceIpAddress.hashCode ^
      consentVersion.hashCode;

  factory OPCSubmitReq.fromJson(Map<String, dynamic> json) =>
      _$OPCSubmitReqFromJson(json);

  Map<String, dynamic> toJson() => _$OPCSubmitReqToJson(this);
}
