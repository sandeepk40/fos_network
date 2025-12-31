import "package:json_annotation/json_annotation.dart";
part "file_download_request.g.dart";

@JsonSerializable()
class FileDownloadRequest {
  FileDownloadRequest({
    this.gcpId,
    this.dmsId,
    this.documentId,
  });

  @JsonKey(name: "gcpId")
  String? gcpId;

  @JsonKey(name: "dmsId")
  final String? dmsId;

  @JsonKey(name: "documentID")
  final String? documentId;

  factory FileDownloadRequest.fromJson(Map<String, dynamic> json) =>
      _$FileDownloadRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FileDownloadRequestToJson(this);
}
