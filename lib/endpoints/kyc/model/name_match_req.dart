import "package:json_annotation/json_annotation.dart";

part "name_match_req.g.dart";

@JsonSerializable()
class NameMatchReq {
  @JsonKey(name: "sourceName")
  final String sourceName;

  @JsonKey(name: "targetName")
  final String targetName;

  @JsonKey(name: "customerId")
  final String? customerId;

  NameMatchReq({
    required this.sourceName,
    required this.targetName,
    this.customerId,
  });

  factory NameMatchReq.fromJson(Map<String, dynamic> json) =>
      _$NameMatchReqFromJson(json);

  Map<String, dynamic> toJson() => _$NameMatchReqToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NameMatchReq &&
          runtimeType == other.runtimeType &&
          sourceName == other.sourceName &&
          targetName == other.targetName &&
          customerId == other.customerId;

  @override
  int get hashCode =>
      sourceName.hashCode ^ targetName.hashCode ^ customerId.hashCode;
}