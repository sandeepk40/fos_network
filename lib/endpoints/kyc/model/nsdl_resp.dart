import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "nsdl_resp.g.dart";

@JsonSerializable()
class NsdlResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  NsdlData? data;

  NsdlResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      this.data});

  factory NsdlResp.fromJson(Map<String, dynamic> json) =>
      _$NsdlRespFromJson(json);

  Map<String, dynamic> toJson() => _$NsdlRespToJson(this);
}

@JsonSerializable()
class NsdlData {
  @JsonKey(name: "panVerifyStatus")
  final String panVerifyStatus;

  @JsonKey(name: "fullName")
  late String? fullName;

  @JsonKey(name: "dob")
  late String? dob;

  NsdlData({required this.panVerifyStatus, this.fullName = "", this.dob = ""});

  factory NsdlData.fromJson(Map<String, dynamic> json) =>
      _$NsdlDataFromJson(json);

  Map<String, dynamic> toJson() => _$NsdlDataToJson(this);

  PanVerifyStatus get panStatus =>
      PanVerifyStatus.values.byName(panVerifyStatus);
}

enum PanVerifyStatus { successful, mismatch, invalid }
