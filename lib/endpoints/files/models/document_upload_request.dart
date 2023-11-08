import "package:json_annotation/json_annotation.dart";

part "document_upload_request.g.dart";

@JsonSerializable()
class DocumentUploadRequest {
  @JsonKey(name: "document")
  late String document;
  @JsonKey(name: "key")
  late String key;
  @JsonKey(name: "docIdentifier")
  late String? docIdentifier;

  DocumentUploadRequest({required this.document, required this.key, this.docIdentifier});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is DocumentUploadRequest &&
              runtimeType == other.runtimeType &&
              document == other.document &&
              docIdentifier == other.docIdentifier &&
              key == other.key;

  @override
  int get hashCode => document.hashCode ^ key.hashCode;

  factory DocumentUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentUploadRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentUploadRequestToJson(this);
}