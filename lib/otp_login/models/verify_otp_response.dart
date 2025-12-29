import "package:json_annotation/json_annotation.dart";

import "../../endpoints/common/error_response.dart";
import "../../endpoints/config/models/config_data_model.dart";

part "verify_otp_response.g.dart";

@JsonSerializable()
class VerifyOtpResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late Data? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  VerifyOtpResponse({required this.status, this.data, this.errorResponse});

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyOtpResponseToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "authCode")
  String? authCode;

  Data({this.authCode});

  Data.fromJson(Map<String, dynamic> json) {
    authCode = json['auth_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['auth_code'] = this.authCode;
    return data;
  }
}