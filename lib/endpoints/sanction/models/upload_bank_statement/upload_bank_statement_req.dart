import "package:json_annotation/json_annotation.dart";

part "upload_bank_statement_req.g.dart";

@JsonSerializable()
class UploadBankStatementReq {
  @JsonKey(name: "dmsDocIds")
  final List<String> dmsDocIds;

  @JsonKey(name: "password")
  final String password;

  @JsonKey(name: "bankName")
  final String bankName;

  @JsonKey(name: "modeOfVerification")
  final String modeOfVerification;

  @JsonKey(name: "applicationId")
  final String applicationId;

  @JsonKey(name: "customerId")
  final String customerId;

  @JsonKey(name: "institutionId")
  final String institutionId;

  UploadBankStatementReq({
    required this.dmsDocIds,
    required this.password,
    required this.bankName,
    required this.modeOfVerification,
    required this.applicationId,
    required this.customerId,
    required this.institutionId,
  });

  factory UploadBankStatementReq.fromJson(Map<String, dynamic> json) =>
      _$UploadBankStatementReqFromJson(json);

  Map<String, dynamic> toJson() => _$UploadBankStatementReqToJson(this);

  @override
  String toString() => toJson().toString();
}