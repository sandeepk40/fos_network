import "package:json_annotation/json_annotation.dart";

import "../lead_resp.dart";

part "secondary_applicant_form_v2.g.dart";

@JsonSerializable()
class SecondaryApplicantFormV2 {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "template")
  final String template;

  @JsonKey(name: "jsonKey")
  final String jsonKey;

  @JsonKey(name: "isVisible")
  final bool isVisible;

  @JsonKey(name: "fields")
  final List<LeadFields> fields;

  SecondaryApplicantFormV2(
      {required this.title,
      required this.template,
      required this.jsonKey,
      required this.isVisible,
      required this.fields});

  factory SecondaryApplicantFormV2.fromJson(Map<String, dynamic> json) =>
      _$SecondaryApplicantFormV2FromJson(json);

  Map<String, dynamic> toJson() => _$SecondaryApplicantFormV2ToJson(this);
}
