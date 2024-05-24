import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "registration_resp.g.dart";

@JsonSerializable()
class RegistrationResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  RegistrationData? data;

  RegistrationResp(
      {required this.status, this.errorCode = "", this.errorResponse});

  factory RegistrationResp.fromJson(Map<String, dynamic> json) =>
      _$RegistrationRespFromJson(json);

  Map<String, dynamic> toJson() => _$RegistrationRespToJson(this);
}

@JsonSerializable()
class RegistrationData {
  @JsonKey(name: "minimumVersion")
  late MinimumVersion minimumVersion;

  RegistrationData({required this.minimumVersion});

  factory RegistrationData.fromJson(Map<String, dynamic> json) =>
      _$RegistrationDataFromJson(json);

  Map<String, dynamic> toJson() => _$RegistrationDataToJson(this);
}

@JsonSerializable()
class MinimumVersion {
  @JsonKey(name: "android")
  late String android;
  @JsonKey(name: "ios")
  late String ios;

  MinimumVersion({required this.ios, required this.android});

  factory MinimumVersion.fromJson(Map<String, dynamic> json) =>
      _$MinimumVersionFromJson(json);

  Map<String, dynamic> toJson() => _$MinimumVersionToJson(this);
}
