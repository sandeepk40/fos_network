import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "document_defer_response.g.dart";

@JsonSerializable()
class DocumentDeferResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final List<DeferredDocumentsResponse>? data;

  DocumentDeferResponse(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      this.data});

  factory DocumentDeferResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentDeferResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentDeferResponseToJson(this);
}

@JsonSerializable()
class DeferredDocumentsResponse {
  @JsonKey(name: "deferralTillDate")
  late String? deferralTillDate;

  @JsonKey(name: "docReferenceId")
  late String docReferenceId;

  @JsonKey(name: "reason")
  late String? reason;

  @JsonKey(name: "comments")
  late String comments;

  @JsonKey(name: "approval")
  late String? approval;

  DeferredDocumentsResponse(
      {required this.deferralTillDate,
      required this.docReferenceId,
      required this.reason,
      required this.comments,
      required this.approval});

  factory DeferredDocumentsResponse.fromJson(Map<String, dynamic> json) =>
      _$DeferredDocumentsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeferredDocumentsResponseToJson(this);
}
