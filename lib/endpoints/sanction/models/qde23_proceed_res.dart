import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "qde23_proceed_res.g.dart";

@JsonSerializable()
class Qde23ProceedRes {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  Qde23ProceedRes({
    required this.status,
    this.errorResponse
  });

  factory Qde23ProceedRes.fromJson(Map<String, dynamic> json) =>
      _$Qde23ProceedResFromJson(json);

  Map<String, dynamic> toJson() => _$Qde23ProceedResToJson(this);
}