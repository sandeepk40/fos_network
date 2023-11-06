import "package:json_annotation/json_annotation.dart";

part "residential_detail_req.g.dart";

@JsonSerializable()
class ResidentialDetailReq {
  @JsonKey(name: "customerId")
  late String? customerId;

  @JsonKey(name: "addressType")
  late String? addressType;

  @JsonKey(name: "residenceType")
  late String? residenceType;

  @JsonKey(name: "residenceStability")
  late bool? residenceStability;

  ResidentialDetailReq(
      {required this.customerId,
      required this.addressType,
      required this.residenceType,
      required this.residenceStability});

  factory ResidentialDetailReq.fromJson(Map<String, dynamic> json) =>
      _$ResidentialDetailReqFromJson(json);
  Map<String, dynamic> toJson() => _$ResidentialDetailReqToJson(this);
}
