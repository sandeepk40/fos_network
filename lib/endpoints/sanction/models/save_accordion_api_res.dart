import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "save_accordion_api_res.g.dart";

@JsonSerializable()
class SaveAccordionStatusRes {
  SaveAccordionStatusRes({required this.status, this.errorResponse});

  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory SaveAccordionStatusRes.fromJson(Map<String, dynamic> json) =>
      _$SaveAccordionStatusResFromJson(json);

  Map<String, dynamic> toJson() => _$SaveAccordionStatusResToJson(this);
}
