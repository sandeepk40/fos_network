import "package:json_annotation/json_annotation.dart";

import "error_response.dart";

part "accordion_save_resp.g.dart";

@JsonSerializable()
class AccordionSaveResp {
  @JsonKey(name: "status")
  final String? status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  AccordionSaveResp({this.status, this.errorResponse});

  factory AccordionSaveResp.fromJson(Map<String, dynamic> json) =>
      _$AccordionSaveRespFromJson(json);

  Map<String, dynamic> toJson() => _$AccordionSaveRespToJson(this);
}
