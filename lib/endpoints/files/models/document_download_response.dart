import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "document_download_response.g.dart";

@JsonSerializable()
class DocumentDownloadResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorDocResponse;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  GetUploadedDocumentData? data;

  DocumentDownloadResponse(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory DocumentDownloadResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentDownloadResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentDownloadResponseToJson(this);
}

@JsonSerializable()
class GetUploadedDocumentData {
  @JsonKey(name: "name")
  late String name;

  @JsonKey(name: "extension")
  late String extension;

  @JsonKey(name: "content")
  late String content;

  @JsonKey(name: "docIndex")
  late String? docIndex;

  @JsonKey(name: "docImageName")
  late String? docImageName;

  GetUploadedDocumentData(
      {required this.name,
      required this.extension,
      required this.content,
      this.docImageName,
      this.docIndex});

  factory GetUploadedDocumentData.fromJson(Map<String, dynamic> json) =>
      _$GetUploadedDocumentDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetUploadedDocumentDataToJson(this);
}
