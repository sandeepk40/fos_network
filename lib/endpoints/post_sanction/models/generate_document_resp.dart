import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "generate_document_resp.g.dart";

@JsonSerializable()
class GenerateDocumentResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late String data;

  GenerateDocumentResp(
      {required this.status, this.errorResponse, this.data = ""});

  factory GenerateDocumentResp.fromJson(Map<String, dynamic> json) =>
      _$GenerateDocumentRespFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateDocumentRespToJson(this);
}
