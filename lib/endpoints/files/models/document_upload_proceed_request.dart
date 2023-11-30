import "package:json_annotation/json_annotation.dart";

part "document_upload_proceed_request.g.dart";

@JsonSerializable()
class DocumentUploadProceedRequest {
  @JsonKey(name: "applicationId")
  late String applicationId;

  @JsonKey(name: "leadId")
  late String leadId;

  @JsonKey(name: "customerUUID")
  String customerUUID;

  @JsonKey(name: "renamedDocuments")
  final List<RenameDocumentsRequest> renamedDocuments;

  DocumentUploadProceedRequest(
      {required this.applicationId,
      required this.leadId,
      required this.customerUUID,
      required this.renamedDocuments});
}

@JsonSerializable()
class RenameDocumentsRequest {
  @JsonKey(name: "docId")
  late String docId;

  @JsonKey(name: "documentName")
  late String documentName;

  RenameDocumentsRequest({required this.docId, required this.documentName});
}
