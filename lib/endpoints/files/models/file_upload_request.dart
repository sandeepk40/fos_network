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

  FileUploadRequest({
    required this.content,
    required this.documentName,
    required this.documentReference,
    required this.customerUUId,
    required this.applicationId,
    required this.leadId,
    this.applicantId,
  });

  factory FileUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$FileUploadRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FileUploadRequestToJson(this);
}
