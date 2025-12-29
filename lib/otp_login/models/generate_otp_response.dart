import "package:json_annotation/json_annotation.dart";

import "../../endpoints/common/error_response.dart";

part "generate_otp_response.g.dart";

@JsonSerializable()
class GenerateOtpResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  GenerateOtpResponse({required this.status, this.errorResponse});

  factory GenerateOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$GenerateOtpResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateOtpResponseToJson(this);
}
