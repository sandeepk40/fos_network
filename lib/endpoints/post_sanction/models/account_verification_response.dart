import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "account_verification_response.g.dart";

@JsonSerializable()
class AccountVerificationResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final AccountVerificationData? data;

  AccountVerificationResponse(
      {required this.status, this.errorResponse, this.data});

  factory AccountVerificationResponse.fromJson(Map<String, dynamic> json) =>
      _$AccountVerificationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AccountVerificationResponseToJson(this);
}

@JsonSerializable()
class AccountVerificationData {
  @JsonKey(name: "accountName")
  final String? accountName;

  @JsonKey(name: "accountHolderName")
  final String? accountHolderName;

  @JsonKey(name: "accountNumber")
  final String? accountNumber;

  @JsonKey(name: "ifscCode")
  final String? ifscCode;

  @JsonKey(name: "nameMatchStrength")
  final String? nameMatchStrength;

  @JsonKey(name: "responseMessage")
  final String? responseMessage;

  @JsonKey(name: "accountVerificationState")
  final AccountVerificationState? accountVerificationState;

  @JsonKey(name: "karzaStatusCode")
  final String? karzaStatusCode;

  @JsonKey(name: "active")
  final bool? active;

  @JsonKey(name: "retryAllowed")
  final bool? retryAllowed;

  AccountVerificationData({
    this.accountName,
    this.accountHolderName,
    this.accountNumber,
    this.ifscCode,
    this.nameMatchStrength,
    this.responseMessage,
    this.accountVerificationState,
    this.karzaStatusCode,
    this.active,
    this.retryAllowed,
  });

  factory AccountVerificationData.fromJson(Map<String, dynamic> json) =>
      _$AccountVerificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$AccountVerificationDataToJson(this);
}

enum AccountVerificationState {
  KARZA_VERIFICATION_FAILED,
  KARZA_API_FAILED,
  FUNCTIONAL_FAILURE_MAX_REACHED,
  TECHNICAL_FAILURE_MAX_REACHED,
  SUCCESS_MAX_REACHED,
  KARZA_VERIFICATION_SUCCESSFUL,
  POSIDEX_API_FAILED,
  NAME_MATCH_SUCCESSFUL,
  NAME_MISMATCH,
  NAME_MATCH_FAILED,
  KARZA_BANK_NOT_FOUND,

}
