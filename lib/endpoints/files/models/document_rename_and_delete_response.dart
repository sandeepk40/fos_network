import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "document_rename_and_delete_response.g.dart";

@JsonSerializable()
class DocumentRenameAndDeleteResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  DocumentRenameAndDeleteResponse(
      this.status, this.errorCode, this.errorResponse);

  factory DocumentRenameAndDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentRenameAndDeleteResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DocumentRenameAndDeleteResponseToJson(this);
}
