import "package:json_annotation/json_annotation.dart";

part "file_rename_request.g.dart";

@JsonSerializable()
class FileRenameRequest {
  @JsonKey(name: "content")
  String? content;

  @JsonKey(name: "newDocumentName")
  String? newDocumentName;

  FileRenameRequest({this.content, this.newDocumentName});

  factory FileRenameRequest.fromJson(Map<String, dynamic> json) =>
      _$FileRenameRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FileRenameRequestToJson(this);
}
