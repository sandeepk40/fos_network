import "package:json_annotation/json_annotation.dart";

part "mandate_proceed_req.g.dart";

@JsonSerializable()
class MandateProceedReq {
  @JsonKey(name: "pdc")
  late String pdc;

  @JsonKey(name: "spdc")
  late String spdc;

  MandateProceedReq({required this.pdc, required this.spdc});

  factory MandateProceedReq.fromJson(Map<String, dynamic> json) =>
      _$MandateProceedReqFromJson(json);

  Map<String, dynamic> toJson() => _$MandateProceedReqToJson(this);
}
