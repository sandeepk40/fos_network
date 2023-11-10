import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "save_dde_response.g.dart";

@JsonSerializable()
class SaveDDEResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  SaveDDEResponse(
      {required this.status, this.errorCode = "", this.errorResponse});

  factory SaveDDEResponse.fromJson(Map<String, dynamic> json) =>
      _$SaveDDEResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SaveDDEResponseToJson(this);
}
