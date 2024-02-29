import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "loan_update_res.g.dart";

@JsonSerializable()
class LoanUpdateRes {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  LoanUpdateRes({
    required this.status,
    this.errorResponse,
  });

  factory LoanUpdateRes.fromJson(Map<String, dynamic> json) =>
      _$LoanUpdateResFromJson(json);

  Map<String, dynamic> toJson() => _$LoanUpdateResToJson(this);
}
