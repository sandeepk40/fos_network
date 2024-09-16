import "package:json_annotation/json_annotation.dart";

part "account_verification_request.g.dart";

@JsonSerializable()
class AccountVerificationRequest {
  @JsonKey(name: "customerId")
  final String customerId;

  @JsonKey(name: "ifscCodeUuid")
  final String ifscCodeUuid;

  @JsonKey(name: "ifscCode")
  final String ifscCode;

  @JsonKey(name: "bankName")
  final String bankName;

  @JsonKey(name: "accountNumber")
  final String accountNumber;

  @JsonKey(name: "accountHolderName")
  final String accountHolderName;

  @JsonKey(name: "accountType")
  final String accountType;

  @JsonKey(name: "bankBranchName")
  final String bankBranchName;

  AccountVerificationRequest(
      this.customerId,
      this.ifscCodeUuid,
      this.ifscCode,
      this.bankName,
      this.accountNumber,
      this.accountHolderName,
      this.accountType,
      this.bankBranchName);

  factory AccountVerificationRequest.fromJson(Map<String, dynamic> json) =>
      _$AccountVerificationRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AccountVerificationRequestToJson(this);
}
