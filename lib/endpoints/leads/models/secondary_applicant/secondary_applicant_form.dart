import "package:json_annotation/json_annotation.dart";

import "../lead_resp.dart";

part "secondary_applicant_form.g.dart";

@JsonSerializable()
class SecondaryApplicantForm {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "fields")
  final List<LeadFields> fields;

  SecondaryApplicantForm({required this.title, required this.fields});

  factory SecondaryApplicantForm.fromJson(Map<String, dynamic> json) =>
      _$SecondaryApplicantFormFromJson(json);

  Map<String, dynamic> toJson() => _$SecondaryApplicantFormToJson(this);
}
