import "package:json_annotation/json_annotation.dart";

part "verify_otp_request_params.g.dart";

@JsonSerializable()
class VerifyOtpRequestParams {
  @JsonKey(name: "ipaddress")
  late String? ipaddress;

  @JsonKey(name: "code_verifier")
  late String? codeVerifier;

  @JsonKey(name: "otp")
  late String? otp;

  @JsonKey(name: "client_id")
  late String? clientId;

  VerifyOtpRequestParams(
      {required this.ipaddress, required this.otp, required this.codeVerifier,required this.clientId});

  factory VerifyOtpRequestParams.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpRequestParamsFromJson(json);
  Map<String, dynamic> toJson() => _$VerifyOtpRequestParamsToJson(this);
}
