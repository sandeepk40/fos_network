import "package:json_annotation/json_annotation.dart";

part "mandate_proceed_req.g.dart";

@JsonSerializable()
class MandateProceedReq {
  @JsonKey(name: "applicationId")
  late String applicationId;

  @JsonKey(name: "pdc")
  late String pdc;

  @JsonKey(name: "spdc")
  late String spdc;

  MandateProceedReq(
      {required this.applicationId, required this.pdc, required this.spdc});

  factory MandateProceedReq.fromJson(Map<String, dynamic> json) =>
      _$MandateProceedReqFromJson(json);

  Map<String, dynamic> toJson() => _$MandateProceedReqToJson(this);
}
