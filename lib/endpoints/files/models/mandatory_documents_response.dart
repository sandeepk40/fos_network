import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "mandatory_documents_response.g.dart";

@JsonSerializable()
class MandatoryDocumentsResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  List<MandatoryDocument>? data;

  MandatoryDocumentsResponse(
      {required this.status, this.errorCode, this.errorResponse, this.data});

  factory MandatoryDocumentsResponse.fromJson(Map<String, dynamic> json) =>
      _$MandatoryDocumentsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MandatoryDocumentsResponseToJson(this);
}

@JsonSerializable()
class MandatoryDocument {
  @JsonKey(name: "docRefId")
  late String documentRefId;

  @JsonKey(name: "uploadStatus")
  late bool uploadStatus;

  MandatoryDocument({required this.documentRefId, required this.uploadStatus});

  factory MandatoryDocument.fromJson(Map<String, dynamic> json) =>
      _$MandatoryDocumentFromJson(json);

  Map<String, dynamic> toJson() => _$MandatoryDocumentToJson(this);
}
