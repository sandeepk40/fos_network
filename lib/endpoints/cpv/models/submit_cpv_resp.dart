import "package:json_annotation/json_annotation.dart";

part "submit_cpv_resp.g.dart";

@JsonSerializable()
class SubmitCpvResp {
  @JsonKey(name: "status")
  final String status;

  SubmitCpvResp({
    required this.status,
  });

  factory SubmitCpvResp.fromJson(Map<String, dynamic> json) =>
      _$SubmitCpvRespFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitCpvRespToJson(this);
}
