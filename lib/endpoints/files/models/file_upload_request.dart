import "package:json_annotation/json_annotation.dart";
part "file_upload_request.g.dart";

@JsonSerializable()
class FileUploadRequest {
  @JsonKey(name: "content")
  late String? content;

  @JsonKey(name: "documentName")
  late String? documentName;

  @JsonKey(name: "isDigital")
  late bool? isDigital;

  @JsonKey(name: "gcpId")
  late String? gcpId;

  @JsonKey(name: "gcpUrl")
  late String? gcpUrl;

  @JsonKey(name: "applicantId")
  String? applicantId;

  @JsonKey(name: "applicationId")
  String? applicationId;

  @JsonKey(name: "customerUUId")
  String? customerUUId;
  @JsonKey(name: "documentReference")
  String? documentReference;

  @JsonKey(name: "leadId") 
  String? leadId;

  @JsonKey(name: "extension")
  String? fileExtension;

  FileUploadRequest({
    required this.content,
    required this.documentName,
    this.isDigital,
    this.gcpId,
    this.gcpUrl,
    required this.applicantId,
    required this.applicationId,
    required this.customerUUId,
    required this.documentReference,
    required this.leadId,
    required this.fileExtension,
  });

  factory FileUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$FileUploadRequestFromJson(json);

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
