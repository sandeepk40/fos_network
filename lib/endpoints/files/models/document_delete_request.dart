import "package:json_annotation/json_annotation.dart";

part "document_delete_request.g.dart";

@JsonSerializable()
class DocumentDeleteRequest {
  @JsonKey(name: "documentId")
  String? documentId;

  @JsonKey(name: "gcpId")
  String? gcpId;

  DocumentDeleteRequest({
    this.documentId,
    this.gcpId,
  });
  factory DocumentDeleteRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentDeleteRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentDeleteRequestToJson(this);
}
