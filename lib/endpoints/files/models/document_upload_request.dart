import "package:json_annotation/json_annotation.dart";

part "document_upload_request.g.dart";

@JsonSerializable()
class DocumentUploadRequest {
  @JsonKey(name: "document")
  late String document;
  @JsonKey(name: "key")
  late String key;

  DocumentUploadRequest({required this.document, required this.key});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentUploadRequest &&
          runtimeType == other.runtimeType &&
          document == other.document &&
          key == other.key;

  @override
  int get hashCode => document.hashCode ^ key.hashCode;

  factory DocumentUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentUploadRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentUploadRequestToJson(this);
}
