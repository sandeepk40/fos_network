import "package:json_annotation/json_annotation.dart";

part "file_update_request.g.dart";

@JsonSerializable()
class FileUpdateRequest {
  @JsonKey(name: "content")
  String? content;

  @JsonKey(name: "newDocumentName")
  String? newDocumentName;

  FileUpdateRequest({this.content, this.newDocumentName});

  factory FileUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$FileUpdateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FileUpdateRequestToJson(this);
}
