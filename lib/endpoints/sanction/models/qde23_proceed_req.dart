import "package:json_annotation/json_annotation.dart";

part "qde23_proceed_req.g.dart";

@JsonSerializable()
class Qde23ProceedReq {
  @JsonKey(name: "applicationNumber")
  final String applicationNumber;

  @JsonKey(name: "isOverrideState")
  final bool isOverrideState;

  Qde23ProceedReq({
    required this.applicationNumber, required this.isOverrideState
  });

  factory Qde23ProceedReq.fromJson(Map<String, dynamic> json) =>
      _$Qde23ProceedReqFromJson(json);

  Map<String, dynamic> toJson() => _$Qde23ProceedReqToJson(this);
}
