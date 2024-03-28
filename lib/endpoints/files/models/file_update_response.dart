import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "file_update_response.g.dart";

@JsonSerializable()
class FileUpdateResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  FileUpdateResponse(
      {required this.status, this.errorCode = "", this.errorResponse});

  factory FileUpdateResponse.fromJson(Map<String, dynamic> json) =>
      _$FileUpdateResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FileUpdateResponseToJson(this);
}
