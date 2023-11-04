import "package:json_annotation/json_annotation.dart";

part "withdraw_req.g.dart";

@JsonSerializable()
class WithdrawReq {
  @JsonKey(name: "reason")
  late String reason;

  @JsonKey(name: "comments")
  late String comments;

  @JsonKey(name: "changedBusinessUnit")
  late String? changedBusinessUnit;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WithdrawReq &&
          runtimeType == other.runtimeType &&
          reason == other.reason &&
          comments == other.comments;

  @override
  int get hashCode => reason.hashCode ^ comments.hashCode;

  //Added this to check contents in test

  WithdrawReq(
      {required this.reason, required this.comments, this.changedBusinessUnit});

  factory WithdrawReq.fromJson(Map<String, dynamic> json) =>
      _$WithdrawReqFromJson(json);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      "reason": reason,
      "comments": comments,
    };

    if (changedBusinessUnit != null && changedBusinessUnit!.isNotEmpty) {
      data["changedBusinessUnit"] = changedBusinessUnit;
    }

    return data;
  }
}
