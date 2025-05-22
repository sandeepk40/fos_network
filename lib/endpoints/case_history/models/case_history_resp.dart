import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "case_history_resp.g.dart";

@JsonSerializable()
class CaseHistoryResp {
  @JsonKey(name: "data")
  late List<CaseHistoryItem> data;

  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  CaseHistoryResp({
    required this.data,
    this.errorCode,
    this.errorResponse,
  });

  factory CaseHistoryResp.fromJson(Map<String, dynamic> json) =>
      _$CaseHistoryRespFromJson(json);

  Map<String, dynamic> toJson() => _$CaseHistoryRespToJson(this);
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
  late Comments? comments;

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

@JsonSerializable()
class Comments {
  @JsonKey(name: "tvrRemarks")
  late List<TVRRemarksComments>? tvrRemarksComments;

  @JsonKey(name: "preDoVerifications")
  late PreDOVerifications? preDoVerifications;

  @JsonKey(name: "caseHistoryComments")
  late List<String>? caseHistoryComments;

  @JsonKey(name: "disbursementRemark")
  late DisbursementRemark? disbursementRemark;


  Comments({
    required this.tvrRemarksComments,
    required this.preDoVerifications,
    required this.caseHistoryComments,
    required this.disbursementRemark,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Comments &&
          runtimeType == other.runtimeType &&
          tvrRemarksComments == other.tvrRemarksComments &&
          preDoVerifications == other.preDoVerifications &&
          caseHistoryComments == other.caseHistoryComments;

  @override
  int get hashCode =>
      tvrRemarksComments.hashCode ^
      preDoVerifications.hashCode ^
      caseHistoryComments.hashCode;

  factory Comments.fromJson(Map<String, dynamic> json) =>
      _$CommentsFromJson(json);

  Map<String, dynamic> toJson() => _$CommentsToJson(this);
}

@JsonSerializable()
class TVRRemarksComments {
  @JsonKey(name: "remarks")
  late List<String> remarks;

  @JsonKey(name: "applicantId")
  late String? applicantId;

  @JsonKey(name: "sectionName")
  late String? sectionName;

  TVRRemarksComments(
      {required this.remarks,
      required this.applicantId,
      required this.sectionName});

  factory TVRRemarksComments.fromJson(Map<String, dynamic> json) =>
      _$TVRRemarksCommentsFromJson(json);

  Map<String, dynamic> toJson() => _$TVRRemarksCommentsToJson(this);
}

@JsonSerializable()
class PreDOVerifications {
  @JsonKey(name: "cpcRemarks")
  late List<String?> cpcRemarks;

  PreDOVerifications({required this.cpcRemarks});

  factory PreDOVerifications.fromJson(Map<String, dynamic> json) =>
      _$PreDOVerificationsFromJson(json);

  Map<String, dynamic> toJson() => _$PreDOVerificationsToJson(this);
}

@JsonSerializable()
class DisbursementRemark {
  @JsonKey(name: "cpcRemarks")
  late List<String?> cpcRemarks;

  DisbursementRemark({required this.cpcRemarks});

  factory DisbursementRemark.fromJson(Map<String, dynamic> json) =>
      _$DisbursementRemarkFromJson(json);

  Map<String, dynamic> toJson() => _$DisbursementRemarkToJson(this);
}
