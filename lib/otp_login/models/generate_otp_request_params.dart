import "package:json_annotation/json_annotation.dart";

part "generate_otp_request_params.g.dart";

@JsonSerializable()
class GenerateOtpRequestParams {
  @JsonKey(name: "deviceId")
  late String? deviceId;

  @JsonKey(name: "mobileLast4")
  late String? mobileNumber;

  @JsonKey(name: "ipaddress")
  late String? ipaddress;

  @JsonKey(name: "code_challenge")
  late String? codeChallenge;

  @JsonKey(name: "code_challenge_method")
  late String? codeChallengeMethod;

  @JsonKey(name: "client_id")
  late String? clientId;

  GenerateOtpRequestParams(
      {required this.deviceId,
      required this.mobileNumber,
      required this.ipaddress,
      required this.clientId,
      required this.codeChallenge,
      required this.codeChallengeMethod});

  factory GenerateOtpRequestParams.fromJson(Map<String, dynamic> json) =>
      _$GenerateOtpRequestParamsFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateOtpRequestParamsToJson(this);
}
