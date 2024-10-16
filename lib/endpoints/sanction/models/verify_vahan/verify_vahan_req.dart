import "package:json_annotation/json_annotation.dart";
part "verify_vahan_req.g.dart";

@JsonSerializable()
class VerifyVahanReq {
  @JsonKey(name: "vehicleRegistrationNumber")
  final String vehicleRegistrationNumber;

  @JsonKey(name: "leadId")
  final String leadId;

  VerifyVahanReq({
    required this.vehicleRegistrationNumber,
    required this.leadId,
  });

  factory VerifyVahanReq.fromJson(Map<String, dynamic> json) =>
      _$VerifyVahanReqFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyVahanReqToJson(this);
}
