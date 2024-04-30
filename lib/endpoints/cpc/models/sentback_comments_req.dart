import "package:json_annotation/json_annotation.dart";

part "sentback_comments_req.g.dart";

@JsonSerializable()
class SentbackCommentsReq {
  @JsonKey(name: "type")
  late String type;

  @JsonKey(name: "comments")
  late String comments;

  SentbackCommentsReq({required this.type, required this.comments});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SentbackCommentsReq &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          comments == other.comments;

  @override
  int get hashCode => type.hashCode ^ comments.hashCode;

  factory SentbackCommentsReq.fromJson(Map<String, dynamic> json) =>
      _$SentbackCommentsReqFromJson(json);

  Map<String, dynamic> toJson() => _$SentbackCommentsReqToJson(this);
}

enum CommentsType { tvr, cpc, cpc_pre_do }
