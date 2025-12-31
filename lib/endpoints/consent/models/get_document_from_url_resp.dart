import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "../../files/models/document_download_response.dart";
part "get_document_from_url_resp.g.dart";

@JsonSerializable()
class GetUploadedDocumentResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  GetUploadedDocumentData data;

  GetUploadedDocumentResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory GetUploadedDocumentResp.fromJson(Map<String, dynamic> json) =>
      _$GetUploadedDocumentRespFromJson(json);

  Map<String, dynamic> toJson() => _$GetUploadedDocumentRespToJson(this);
}

// @JsonSerializable()
// class GetUploadedDocumentData {
//   @JsonKey(name: "name")
//   late String name;

//   @JsonKey(name: "extension")
//   late String extension;

//   @JsonKey(name: "content")
//   late String content;

//   GetUploadedDocumentData(
//       {required this.name, required this.extension, required this.content});

//   factory GetUploadedDocumentData.fromJson(Map<String, dynamic> json) =>
//       _$GetUploadedDocumentDataFromJson(json);

//   Map<String, dynamic> toJson() => _$GetUploadedDocumentDataToJson(this);
// }
