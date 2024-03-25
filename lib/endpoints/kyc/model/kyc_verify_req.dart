import "package:json_annotation/json_annotation.dart";

part "kyc_verify_req.g.dart";

@JsonSerializable()
class KycVerifyReq {
  @JsonKey(name: "panNumber")
  late String panNumber;

  @JsonKey(name: "customerId")
  late String customerId;

  @JsonKey(name: "firstName")
  late String firstName;

  @JsonKey(name: "lastName")
  late String lastName;

  @JsonKey(name: "nameOnConsent")
  late String nameOnConsent;

  @JsonKey(name: "dob")
  late String dob;

  @JsonKey(name: "nameOnPan")
  late String nameOnPan;

  KycVerifyReq(
      {required this.panNumber,
      required this.customerId,
      this.firstName = "",
      this.lastName = "",
      this.nameOnConsent = "",
      this.dob = "",
      this.nameOnPan = ""});

  factory KycVerifyReq.fromJson(Map<String, dynamic> json) =>
      _$KycVerifyReqFromJson(json);

  Map<String, dynamic> toJson() => _$KycVerifyReqToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KycVerifyReq &&
          runtimeType == other.runtimeType &&
          panNumber == other.panNumber &&
          customerId == other.customerId;

  @override
  int get hashCode => panNumber.hashCode ^ customerId.hashCode;
}
