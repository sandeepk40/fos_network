import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "withdraw_resp.g.dart";

@JsonSerializable()
class WithdrawResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late WithdrawData? data;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  WithdrawResp(
      {required this.status,
      this.data,
      this.errorCode = "",
      this.errorResponse});

  factory WithdrawResp.fromJson(Map<String, dynamic> json) =>
      _$WithdrawRespFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawRespToJson(this);
}

@JsonSerializable()
class WithdrawData {
  @JsonKey(name: "appId")
  final String? appId;

  WithdrawData({this.appId});

  factory WithdrawData.fromJson(Map<String, dynamic> json) =>
      _$WithdrawDataFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawDataToJson(this);
}
