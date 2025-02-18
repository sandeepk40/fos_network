import "package:json_annotation/json_annotation.dart";

part "upload_mandate_document_req.g.dart";

@JsonSerializable()
class UploadMandateDocumentReq {
  @JsonKey(name: "applicationId")
  late String applicationId;

  @JsonKey(name: "content")
  late String content;

  @JsonKey(name: "documentName")
  late String? documentName;

  UploadMandateDocumentReq(
      {required this.applicationId, required this.content, this.documentName});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UploadMandateDocumentReq &&
          runtimeType == other.runtimeType &&
          applicationId == other.applicationId &&
          content == other.content &&
          documentName == other.documentName;

  @override
  int get hashCode =>
      applicationId.hashCode ^ content.hashCode ^ documentName.hashCode;

  factory UploadMandateDocumentReq.fromJson(Map<String, dynamic> json) =>
      _$UploadMandateDocumentReqFromJson(json);

  Map<String, dynamic> toJson() => _$UploadMandateDocumentReqToJson(this);
}
