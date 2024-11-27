import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "penny_drop_response.g.dart";

@JsonSerializable()
class PennyDropResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final PennyDropData? pennyDropData;

  PennyDropResponse(
      {required this.status, this.errorResponse, this.pennyDropData});

  factory PennyDropResponse.fromJson(Map<String, dynamic> json) =>
      _$PennyDropResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PennyDropResponseToJson(this);
}

@JsonSerializable()
class PennyDropData {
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
  final PennyDropState? accountVerificationState;

  @JsonKey(name: "karzaStatusCode")
  final String? karzaStatusCode;

  @JsonKey(name: "active")
  final bool? active;

  @JsonKey(name: "retryAllowed")
  final bool? retryAllowed;

  PennyDropData({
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

  factory PennyDropData.fromJson(Map<String, dynamic> json) =>
      _$PennyDropDataFromJson(json);

  Map<String, dynamic> toJson() => _$PennyDropDataToJson(this);
}

enum PennyDropState {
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
