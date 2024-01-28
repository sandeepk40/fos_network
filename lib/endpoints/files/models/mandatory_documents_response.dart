import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "mandatory_documents_response.g.dart";

@JsonSerializable()
class MandatoryDocumentsResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final List<MandatoryDocument>? data;

  MandatoryDocumentsResponse(
      {required this.status,  this.errorResponse, this.data});

  factory MandatoryDocumentsResponse.fromJson(Map<String, dynamic> json) =>
      _$MandatoryDocumentsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MandatoryDocumentsResponseToJson(this);
}

@JsonSerializable()
class MandatoryDocument {
  @JsonKey(name: "docRefId")
  late String documentRefId;

  @JsonKey(name: "isUploaded")
  late bool isUploaded;

  MandatoryDocument({required this.documentRefId, required this.isUploaded});

  factory MandatoryDocument.fromJson(Map<String, dynamic> json) =>
      _$MandatoryDocumentFromJson(json);

  Map<String, dynamic> toJson() => _$MandatoryDocumentToJson(this);
}
