import "package:json_annotation/json_annotation.dart";

part "ta_adjustment_proceed_req.g.dart";

@JsonSerializable()
class TaAdjustmentProceedReq {
  @JsonKey(name: "disbursementType")
  late String disbursementType;

  @JsonKey(name: "comment")
  late String comment;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaAdjustmentProceedReq &&
          runtimeType == other.runtimeType &&
          disbursementType == other.disbursementType &&
          comment == other.comment;

  @override
  int get hashCode => disbursementType.hashCode ^ comment.hashCode;

  TaAdjustmentProceedReq(
      {required this.disbursementType, required this.comment});

  factory TaAdjustmentProceedReq.fromJson(Map<String, dynamic> json) =>
      _$TaAdjustmentProceedReqFromJson(json);

  Map<String, dynamic> toJson() => _$TaAdjustmentProceedReqToJson(this);
}
