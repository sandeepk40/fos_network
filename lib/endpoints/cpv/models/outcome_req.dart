import "package:json_annotation/json_annotation.dart";

part "outcome_req.g.dart";

@JsonSerializable()
class OutcomeReqModel {
  @JsonKey(name: "cpvOutcome")
  final String outcomeOption;

  @JsonKey(name: "fiRemarks")
  final String fiRemarks;

  @JsonKey(name: "personMet")
  final String nameofPersonMet;

  @JsonKey(name: "relation")
  final String relationshipofPerson;

  OutcomeReqModel({
    required this.outcomeOption,
    required this.fiRemarks,
    required this.nameofPersonMet,
    required this.relationshipofPerson,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OutcomeReqModel &&
          runtimeType == other.runtimeType &&
          outcomeOption == other.outcomeOption &&
          fiRemarks == other.fiRemarks &&
          nameofPersonMet == other.nameofPersonMet &&
          relationshipofPerson == other.relationshipofPerson;

  @override
  int get hashCode =>
      outcomeOption.hashCode ^
      fiRemarks.hashCode ^
      nameofPersonMet.hashCode ^
      relationshipofPerson.hashCode;

  factory OutcomeReqModel.fromJson(Map<String, dynamic> json) =>
      _$OutcomeReqModelFromJson(json);

  Map<String, dynamic> toJson() => _$OutcomeReqModelToJson(this);
}
