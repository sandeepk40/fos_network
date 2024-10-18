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

  @JsonKey(name: "deletedDocuments")
  final List<String> deletedDocuments;

  @JsonKey(name: "deferredDocuments")
  final List<DeferredDocumentsRequest>? deferredDocuments;

  @JsonKey(name: "deviationDocuments")
  final List<DeviationDocumentsRequest>? deviationDocuments;

  @JsonKey(name: "deviationDeferralChangeRequests")
  final List<DeviationDeferredChangeRequest>? deviationDeferralChangeRequest;

  @JsonKey(name: "performSync")
  final bool sendToCPC;

  DocumentUploadProceedRequest(
      {required this.applicationId,
      required this.leadId,
      required this.customerUUID,
      required this.renamedDocuments,
      required this.deletedDocuments,
      this.deviationDeferralChangeRequest,
      this.deferredDocuments,this.deviationDocuments,
      this.sendToCPC = false});

  factory DocumentUploadProceedRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentUploadProceedRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentUploadProceedRequestToJson(this);
}

@JsonSerializable()
class DeviationDeferredChangeRequest {
  @JsonKey(name: "deferralTillDate")
  late String deferralTillDate;

  @JsonKey(name: "docReferenceId")
  late String docReferenceId;

  @JsonKey(name: "reason")
  late String reason;

  @JsonKey(name: "comments")
  late String comments;

  @JsonKey(name: "approval")
  late String approval;

  @JsonKey(name: "docType")
  late String docType;

  DeviationDeferredChangeRequest(
      {required this.deferralTillDate,
        required this.docReferenceId,
        required this.reason,
        required this.comments,
        required this.approval,
        required this.docType});

  factory DeviationDeferredChangeRequest.fromJson(Map<String, dynamic> json) =>
      _$DeviationDeferredChangeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationDeferredChangeRequestToJson(this);
}

@JsonSerializable()
class RenameDocumentsRequest {
  @JsonKey(name: "docId")
  late String docId;

  @JsonKey(name: "documentName")
  late String documentName;

  RenameDocumentsRequest({required this.docId, required this.documentName});

  factory RenameDocumentsRequest.fromJson(Map<String, dynamic> json) =>
      _$RenameDocumentsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RenameDocumentsRequestToJson(this);
}

@JsonSerializable()
class DeferredDocumentsRequest {
  @JsonKey(name: "deferralTillDate")
  late String deferralTillDate;

  @JsonKey(name: "docReferenceId")
  late String docReferenceId;

  @JsonKey(name: "reason")
  late String reason;

  @JsonKey(name: "comments")
  late String comments;

  @JsonKey(name: "approval")
  late String approval;

  @JsonKey(name: "countOfPdcsUploaded")
  late int? countOfPdcUploaded;

  DeferredDocumentsRequest(
      {required this.deferralTillDate,
      required this.docReferenceId,
      required this.reason,
      required this.comments,
      required this.approval,
      this.countOfPdcUploaded});

  factory DeferredDocumentsRequest.fromJson(Map<String, dynamic> json) =>
      _$DeferredDocumentsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeferredDocumentsRequestToJson(this);
}

@JsonSerializable()
class DeviationDocumentsRequest {

  @JsonKey(name: "docReferenceId")
  late String docReferenceId;

  @JsonKey(name: "reason")
  late String reason;

  @JsonKey(name: "comments")
  late String comments;

  @JsonKey(name: "approval")
  late String approval;

  @JsonKey(name: "countOfPdcsUploaded")
  late int? countOfPdcUploaded;

  DeviationDocumentsRequest(
      {required this.docReferenceId,
        required this.reason,
        required this.comments,
        required this.approval,
        this.countOfPdcUploaded});

  factory DeviationDocumentsRequest.fromJson(Map<String, dynamic> json) =>
      _$DeviationDocumentsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationDocumentsRequestToJson(this);
}
