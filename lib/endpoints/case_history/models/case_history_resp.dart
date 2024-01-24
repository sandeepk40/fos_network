import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "case_history_resp.g.dart";

@JsonSerializable()
class CaseHistortyResp {
  @JsonKey(name: "data")
  late List<CaseHistoryItem> data;

  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  CaseHistortyResp({
    required this.data,
    this.errorCode,
    this.errorResponse,
  });

  factory CaseHistortyResp.fromJson(Map<String, dynamic> json) =>
      _$CaseHistortyRespFromJson(json);

  Map<String, dynamic> toJson() => _$CaseHistortyRespToJson(this);
}

@JsonSerializable()
class CaseHistoryItem {
  @JsonKey(name: "checkpoint")
  late String checkpoint;

  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "dateTime")
  late String? dateTime;

  @JsonKey(name: "type")
  late String? type;

  @JsonKey(name: "user")
  late String? user;

  @JsonKey(name: "comments")
  late List<String>? comments;

  CaseHistoryItem(
      {required this.checkpoint,
      required this.status,
      required this.dateTime,
      required this.type,
      required this.user,
      required this.comments});

  factory CaseHistoryItem.fromJson(Map<String, dynamic> json) =>
      _$CaseHistoryItemFromJson(json);

  Map<String, dynamic> toJson() => _$CaseHistoryItemToJson(this);
}
