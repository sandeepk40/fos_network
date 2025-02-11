import "package:json_annotation/json_annotation.dart";
import "../../../common/error_response.dart";
part "delete_epdf_documents_res.g.dart";

@JsonSerializable()
class DeleteEpdfDocumentsRes {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DeleteEpdfDocumentsRes({
    required this.status,
    this.errorResponse,
  });

  factory DeleteEpdfDocumentsRes.fromJson(Map<String, dynamic> json) =>
      _$DeleteEpdfDocumentsResFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteEpdfDocumentsResToJson(this);
}