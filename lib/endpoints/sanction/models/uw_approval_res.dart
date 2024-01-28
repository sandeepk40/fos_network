import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "uw_approval_res.g.dart";

@JsonSerializable()
class UwApprovalRes {
  UwApprovalRes({
    required this.status,
    this.errorResponse
  });

  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory UwApprovalRes.fromJson(Map<String, dynamic> json) =>
      _$UwApprovalResFromJson(json);

  Map<String, dynamic> toJson() => _$UwApprovalResToJson(this);
}
