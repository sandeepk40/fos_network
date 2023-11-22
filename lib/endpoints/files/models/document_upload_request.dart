import "package:json_annotation/json_annotation.dart";

import "document_meta_data.dart";

part "document_upload_request.g.dart";

@JsonSerializable()
class DocumentUploadRequest {
  @JsonKey(name: "document")
  late String document;
  @JsonKey(name: "key")
  late String key;
  @JsonKey(name: "docIdentifier")
  late String? docIdentifier;
  @JsonKey(name: "docRefId")
  late String? docRefId;
  @JsonKey(name: "docMetaData")
  late DocumentMetaData? documentMetaData;

  DocumentUploadRequest(
      {required this.document,
      required this.key,
      this.docIdentifier,
      this.docRefId,
      this.documentMetaData});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentUploadRequest &&
          runtimeType == other.runtimeType &&
          document == other.document &&
          docIdentifier == other.docIdentifier &&
          docRefId == other.docRefId &&
          key == other.key;

  @override
  int get hashCode => document.hashCode ^ key.hashCode;

  factory DocumentUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentUploadRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentUploadRequestToJson(this);
}
