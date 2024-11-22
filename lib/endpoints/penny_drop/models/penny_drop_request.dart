import "package:json_annotation/json_annotation.dart";

part "penny_drop_request.g.dart";

@JsonSerializable()
class PennyDropRequest {
  @JsonKey(name: "customerId")
  String customerId;

  @JsonKey(name: "ifscCodeUuid")
  String ifscCodeUuid;

  @JsonKey(name: "ifscCode")
  String ifscCode;

  @JsonKey(name: "bankName")
  String bankName;

  @JsonKey(name: "accountNumber")
  String accountNumber;

  @JsonKey(name: "accountHolderName")
  String accountHolderName;

  @JsonKey(name: "accountType")
  String accountType;

  @JsonKey(name: "bankBranchName")
  String bankBranchName;

  PennyDropRequest(
      {this.customerId = "",
      this.ifscCodeUuid = "",
      this.ifscCode = "",
      this.bankName = "",
      this.accountNumber = "",
      this.accountHolderName = "",
      this.accountType = "",
      this.bankBranchName = ""});

  factory PennyDropRequest.fromJson(Map<String, dynamic> json) =>
      _$PennyDropRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PennyDropRequestToJson(this);
}
