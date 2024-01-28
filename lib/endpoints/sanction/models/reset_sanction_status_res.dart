import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "reset_sanction_status_res.g.dart";

@JsonSerializable()
class ResetSanctionStatusRes {
  ResetSanctionStatusRes({
    required this.status,
    this.errorResponse
  });

  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory ResetSanctionStatusRes.fromJson(Map<String, dynamic> json) =>
      _$ResetSanctionStatusResFromJson(json);

  Map<String, dynamic> toJson() => _$ResetSanctionStatusResToJson(this);
}
