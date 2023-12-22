import "package:json_annotation/json_annotation.dart";

part "file_rename_request.g.dart";

@JsonSerializable()
class FileRenameRequest {
  @JsonKey(name: "content")
  late String content;

  @JsonKey(name: "newDocumentName")
  late String newDocumentName;

  FileRenameRequest({required this.content, required this.newDocumentName});

  factory FileRenameRequest.fromJson(Map<String, dynamic> json) =>
      _$FileRenameRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FileRenameRequestToJson(this);
}
