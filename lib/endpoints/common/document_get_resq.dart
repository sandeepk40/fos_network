import "package:json_annotation/json_annotation.dart";

import "error_response.dart";
part "document_get_resq.g.dart";

@JsonSerializable()
class DocumentGetResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  DocumentGetData data;

  DocumentGetResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory DocumentGetResp.fromJson(Map<String, dynamic> json) =>
      _$DocumentGetRespFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentGetRespToJson(this);
}

@JsonSerializable()
class DocumentGetData {
  @JsonKey(name: "name")
  late String name;

  @JsonKey(name: "extension")
  late String extension;

  @JsonKey(name: "content")
  late String content;

  DocumentGetData(
      {required this.name, required this.extension, required this.content});

  factory DocumentGetData.fromJson(Map<String, dynamic> json) =>
      _$DocumentGetDataFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentGetDataToJson(this);
}
