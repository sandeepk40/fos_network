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

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResidentialDetailReq &&
          runtimeType == other.runtimeType &&
          customerId == other.customerId &&
          addressType == other.addressType &&
          residenceType == other.residenceType &&
          residenceStability == other.residenceStability;

  @override
  int get hashCode =>
      customerId.hashCode ^
      addressType.hashCode ^
      residenceType.hashCode ^
      residenceStability.hashCode;

  factory ResidentialDetailReq.fromJson(Map<String, dynamic> json) =>
      _$ResidentialDetailReqFromJson(json);
  Map<String, dynamic> toJson() => _$ResidentialDetailReqToJson(this);
}
