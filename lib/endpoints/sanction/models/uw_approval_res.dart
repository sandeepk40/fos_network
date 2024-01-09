import "package:json_annotation/json_annotation.dart";

part "uw_approval_res.g.dart";

@JsonSerializable()
class UwApprovalRes {
  UwApprovalRes({
    required this.status,
  });

  @JsonKey(name: "status")
  final String? status;

  factory UwApprovalRes.fromJson(Map<String, dynamic> json) =>
      _$UwApprovalResFromJson(json);

  Map<String, dynamic> toJson() => _$UwApprovalResToJson(this);
}
