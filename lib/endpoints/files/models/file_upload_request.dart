import "package:json_annotation/json_annotation.dart";

part "file_upload_request.g.dart";

@JsonSerializable()
class FileUploadRequest {
  @JsonKey(name: "content")
  late String content;

  @JsonKey(name: "documentName")
  late String documentName;

  @JsonKey(name: "documentReference")
  late String? documentReference;

  @JsonKey(name: "customerUUId")
  late String? customerUUId;

  @JsonKey(name: "applicationId")
  late String? applicationId;

  @JsonKey(name: "leadId")
  late String? leadId;

  @JsonKey(name: "applicantId")
  late String? applicantId;

  @JsonKey(name: "isDigital")
  late bool? isDigital;

  FileUploadRequest({
    required this.content,
    required this.documentName,
    required this.documentReference,
    required this.customerUUId,
    required this.applicationId,
    required this.leadId,
    this.applicantId,
    this.isDigital,
  });

  factory FileUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$FileUploadRequestFromJson(json);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FileUploadRequest &&
          runtimeType == other.runtimeType &&
          content == other.content &&
          documentName == other.documentName &&
          documentReference == other.documentReference &&
          customerUUId == other.customerUUId &&
          applicationId == other.applicationId &&
          leadId == other.leadId &&
          applicantId == other.applicantId;

  @override
  int get hashCode =>
      content.hashCode ^
      documentName.hashCode ^
      documentReference.hashCode ^
      customerUUId.hashCode ^
      applicationId.hashCode ^
      leadId.hashCode ^
      applicantId.hashCode;

  Map<String, dynamic> toJson() => _$FileUploadRequestToJson(this);

  String? isValidRequest() {
    try {
      String? error;
      if (this.documentReference == null || this.documentReference!.isEmpty) {
        error = "Please do master sync through kebab menu & try again.";
      } else if (this.content == null || this.content!.isEmpty) {
        error = "Document content is empty.\nPlease upload again.";
      }
      return error;
    } catch (e) {
      return null;
    }
  }
}
