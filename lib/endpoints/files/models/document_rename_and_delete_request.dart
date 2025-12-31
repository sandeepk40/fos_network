import "package:json_annotation/json_annotation.dart";

import "document_delete_request.dart";
import "document_upload_proceed_request.dart";

part "document_rename_and_delete_request.g.dart";

@JsonSerializable()
class DocumentRenameAndDeleteRequest {
  @JsonKey(name: "renamedDocuments")
  List<RenameDocumentsRequest>? renamedDocuments;

  @JsonKey(name: "deletedDocuments")
  List<DocumentDeleteRequest>? deletedDocuments;

  DocumentRenameAndDeleteRequest(
      {this.renamedDocuments, this.deletedDocuments});

  factory DocumentRenameAndDeleteRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentRenameAndDeleteRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentRenameAndDeleteRequestToJson(this);
}
