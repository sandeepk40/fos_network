import "package:json_annotation/json_annotation.dart";

part "verify_vahan_req_zoop.g.dart";

@JsonSerializable()
class VerifyVahanReqZoop {
  @JsonKey(name: "vehicleRegistrationNumber")
  final String vehicleRegistrationNumber;
  @JsonKey(name: "leadId")
  final String leadId;

  VerifyVahanReqZoop({
    required this.vehicleRegistrationNumber,
    required this.leadId,
  });

  factory VerifyVahanReqZoop.fromJson(Map<String, dynamic> json) =>
      _$VerifyVahanReqZoopFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyVahanReqZoopToJson(this);
}
