import "package:json_annotation/json_annotation.dart";

part "sentback_comments_req.g.dart";

@JsonSerializable()
class SentbackCommentsReq {
  @JsonKey(name: "type")
  late String type;

  @JsonKey(name: "comments")
  late String comments;

  SentbackCommentsReq({required this.type, required this.comments});

  factory SentbackCommentsReq.fromJson(Map<String, dynamic> json) =>
      _$SentbackCommentsReqFromJson(json);

  Map<String, dynamic> toJson() => _$SentbackCommentsReqToJson(this);
}

enum CommentsType { tvr, cpc }
