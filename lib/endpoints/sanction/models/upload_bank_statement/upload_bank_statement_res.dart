import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";


part "upload_bank_statement_res.g.dart";

@JsonSerializable()
class UploadBankStatementRes {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  UploadBankStatementRes({
    required this.status,
    this.errorResponse,
  });

  factory UploadBankStatementRes.fromJson(Map<String, dynamic> json) =>
      _$UploadBankStatementResFromJson(json);

  Map<String, dynamic> toJson() => _$UploadBankStatementResToJson(this);
}