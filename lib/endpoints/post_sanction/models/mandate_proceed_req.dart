import "package:json_annotation/json_annotation.dart";

part "mandate_proceed_req.g.dart";

@JsonSerializable()
class MandateProceedReq {
  @JsonKey(name: "pdc")
  late String pdc;

  @JsonKey(name: "spdc")
  late String spdc;

  @JsonKey(name: "chequeNumber")
  final String? chequeNumber; //@Vidya - added on 22-05-2024

  @JsonKey(name: "deferredDocuments")
  final List<DefferredDocuments>? defferredDocuments;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MandateProceedReq &&
          runtimeType == other.runtimeType &&
          pdc == other.pdc &&
          spdc == other.spdc;

  @override
  int get hashCode => pdc.hashCode ^ spdc.hashCode;

  MandateProceedReq(
      {required this.pdc,
      required this.spdc,
      this.chequeNumber,
      this.defferredDocuments});

  factory MandateProceedReq.fromJson(Map<String, dynamic> json) =>
      _$MandateProceedReqFromJson(json);

  Map<String, dynamic> toJson() => _$MandateProceedReqToJson(this);
}

@JsonSerializable()
class DefferredDocuments {
  @JsonKey(name: "deferralTillDate")
  late String deferralTillDate;

  @JsonKey(name: "docReferenceId")
  late String docReferenceId;

  @JsonKey(name: "reason")
  late String reason;

  @JsonKey(name: "comments")
  late String comments;

  @JsonKey(name: "approval")
  late String approval;

  @JsonKey(name: "countOfPdcsUploaded")
  late int countOfPdcsUploaded;

  DefferredDocuments(
      {required this.deferralTillDate,
      required this.docReferenceId,
      required this.reason,
      required this.comments,
      required this.approval,
      required this.countOfPdcsUploaded});

  factory DefferredDocuments.fromJson(Map<String, dynamic> json) =>
      _$DefferredDocumentsFromJson(json);
  Map<String, dynamic> toJson() => _$DefferredDocumentsToJson(this);
}
