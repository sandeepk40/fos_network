import "package:json_annotation/json_annotation.dart";

import "error_response.dart";

part "accordion_save_resp.g.dart";

@JsonSerializable()
class AccordionSaveResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  AccordionSaveResp(
      {required this.status, this.errorCode = "", this.errorResponse});

  factory AccordionSaveResp.fromJson(Map<String, dynamic> json) =>
      _$AccordionSaveRespFromJson(json);

  Map<String, dynamic> toJson() => _$AccordionSaveRespToJson(this);
}
