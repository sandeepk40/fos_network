import "package:json_annotation/json_annotation.dart";

part "error_response.g.dart";

@JsonSerializable()
class ErrorResponse {
  @JsonKey(name: "code")
  final String code;

  @JsonKey(name: "messages")
  final List<String> messages;

  ErrorResponse(this.code, this.messages);

  factory ErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorResponseToJson(this);
}
