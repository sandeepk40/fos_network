import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "file_rename_response.g.dart";

@JsonSerializable()
class FileRenameResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  FileRenameResponse(
      {required this.status, this.errorCode = "", this.errorResponse});

  factory FileRenameResponse.fromJson(Map<String, dynamic> json) =>
      _$FileRenameResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FileRenameResponseToJson(this);
}
