import "package:json_annotation/json_annotation.dart";

part "upload_mandate_document_req.g.dart";

@JsonSerializable()
class UploadMandateDocumentReq {
  @JsonKey(name: "applicationId")
  late String applicationId;

  @JsonKey(name: "content")
  late String content;

  UploadMandateDocumentReq({
    required this.applicationId,
    required this.content,
  });

  factory UploadMandateDocumentReq.fromJson(Map<String, dynamic> json) =>
      _$UploadMandateDocumentReqFromJson(json);

  Map<String, dynamic> toJson() => _$UploadMandateDocumentReqToJson(this);
}
