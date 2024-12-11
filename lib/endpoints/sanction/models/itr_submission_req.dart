import "package:json_annotation/json_annotation.dart";
part "itr_submission_req.g.dart";

@JsonSerializable()
class ItrSubmissionReq{
  @JsonKey(name: "transactionCompleteUrl")
  final String transactionCompleteUrl;
  @JsonKey(name: "scanned")
  final String scanned;
  @JsonKey(name: "clientTransactionId")
  final String clientTransactionId;
  @JsonKey(name: "pan")
  final String pan;
  @JsonKey(name: "redirectionUrl")
  final String redirectionUrl;
  @JsonKey(name: "customerId")
  final String customerId;
  @JsonKey(name: "documentId")
  final String documentId;
  @JsonKey(name: "password")
  final String password;
  @JsonKey(name: "incomeProofType")
  final String incomeProofType;
  @JsonKey(name: "modeOfVerification")
  final String modeOfVerification;
  @JsonKey(name: "isPasswordProtected")
  final bool isPasswordProtected;


  ItrSubmissionReq({
    required this.customerId,
    required this.documentId,
    required this.password,
    required this.transactionCompleteUrl,
    required this.scanned,
    required this.clientTransactionId,
    required this.pan,
    required this.redirectionUrl,
    required this.incomeProofType,
    required this.modeOfVerification,
    required this.isPasswordProtected
  });

  factory ItrSubmissionReq.fromJson(Map<String, dynamic> json) =>
      _$ItrSubmissionReqFromJson(json);

  Map<String, dynamic> toJson() => _$ItrSubmissionReqToJson(this);
}