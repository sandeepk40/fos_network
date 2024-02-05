import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "add_comments_resp.g.dart";

@JsonSerializable()
class AddCommentsResp {
  @JsonKey(name: "status")
  final String? status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  AddCommentsResp({
    required this.status,
    this.errorResponse,
  });

  factory AddCommentsResp.fromJson(Map<String, dynamic> json) =>
      _$AddCommentsRespFromJson(json);

  Map<String, dynamic> toJson() => _$AddCommentsRespToJson(this);
}
