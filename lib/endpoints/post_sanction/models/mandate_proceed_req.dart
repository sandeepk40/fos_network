import "package:json_annotation/json_annotation.dart";

part "mandate_proceed_req.g.dart";

@JsonSerializable()
class MandateProceedReq {
  @JsonKey(name: "pdc")
  late String pdc;

  @JsonKey(name: "spdc")
  late String spdc;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MandateProceedReq &&
          runtimeType == other.runtimeType &&
          pdc == other.pdc &&
          spdc == other.spdc;

  @override
  int get hashCode => pdc.hashCode ^ spdc.hashCode;

  MandateProceedReq({required this.pdc, required this.spdc});

  factory MandateProceedReq.fromJson(Map<String, dynamic> json) =>
      _$MandateProceedReqFromJson(json);

  Map<String, dynamic> toJson() => _$MandateProceedReqToJson(this);
}
