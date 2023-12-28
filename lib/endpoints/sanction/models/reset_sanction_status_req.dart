import "package:json_annotation/json_annotation.dart";

part "reset_sanction_status_req.g.dart";

@JsonSerializable()
class ResetSanctionStatusReq {
  ResetSanctionStatusReq({
    required this.applicationId,
    required this.customerId,
  });

  @JsonKey(name: "applicationId")
  final String applicationId;
  @JsonKey(name: "customerId")
  final String customerId;

  factory ResetSanctionStatusReq.fromJson(Map<String, dynamic> json) =>
      _$ResetSanctionStatusReqFromJson(json);

  Map<String, dynamic> toJson() => _$ResetSanctionStatusReqToJson(this);
}
