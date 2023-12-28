import "package:json_annotation/json_annotation.dart";

part "reset_sanction_status_res.g.dart";

@JsonSerializable()
class ResetSanctionStatusRes {
  ResetSanctionStatusRes({
    required this.status,
  });

  @JsonKey(name: "status")
  final String? status;

  factory ResetSanctionStatusRes.fromJson(Map<String, dynamic> json) =>
      _$ResetSanctionStatusResFromJson(json);

  Map<String, dynamic> toJson() => _$ResetSanctionStatusResToJson(this);
}
