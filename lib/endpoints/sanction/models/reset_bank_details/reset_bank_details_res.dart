import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";


part "reset_bank_details_res.g.dart";

@JsonSerializable()
class ResetBankDetailsRes {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ResetBankDetailsRes({
    required this.status,
    this.errorResponse,
  });

  factory ResetBankDetailsRes.fromJson(Map<String, dynamic> json) =>
      _$ResetBankDetailsResFromJson(json);

  Map<String, dynamic> toJson() => _$ResetBankDetailsResToJson(this);
}