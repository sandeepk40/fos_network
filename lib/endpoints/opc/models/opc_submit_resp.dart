import "package:json_annotation/json_annotation.dart";

part "opc_submit_resp.g.dart";

@JsonSerializable()
class OPCSubmitResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late String data;

  OPCSubmitResp({required this.status, required this.data});

  factory OPCSubmitResp.fromJson(Map<String, dynamic> json) =>
      _$OPCSubmitRespFromJson(json);

  Map<String, dynamic> toJson() => _$OPCSubmitRespToJson(this);
}
