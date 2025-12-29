import "package:json_annotation/json_annotation.dart";

part "regenerate_otp_request_params.g.dart";

@JsonSerializable()
class RegenerateOtpRequestParams {
  @JsonKey(name: "deviceId")
  late String? deviceId;

  @JsonKey(name: "mobileLast4")
  late String? mobileNumber;

  @JsonKey(name: "ipaddress")
  late String? ipaddress;

  @JsonKey(name: "code_verifier")
  late String? codeVerifier;

  @JsonKey(name: "client_id")
  late String? clientId;

  RegenerateOtpRequestParams(
      {required this.deviceId,
      required this.mobileNumber,
      required this.ipaddress,
      required this.clientId,
      required this.codeVerifier});

  factory RegenerateOtpRequestParams.fromJson(Map<String, dynamic> json) =>
      _$RegenerateOtpRequestParamsFromJson(json);

  Map<String, dynamic> toJson() => _$RegenerateOtpRequestParamsToJson(this);
}
