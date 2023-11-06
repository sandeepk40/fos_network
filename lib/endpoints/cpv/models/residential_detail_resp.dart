import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "residential_detail_resp.g.dart";

@JsonSerializable()
class ResidentialDetailResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  ResponseData data;

  ResidentialDetailResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory ResidentialDetailResp.fromJson(Map<String, dynamic> json) =>
      _$ResidentialDetailRespFromJson(json);
  Map<String, dynamic> toJson() => _$ResidentialDetailRespToJson(this);
}

@JsonSerializable()
class ResponseData {
  @JsonKey(name: "residenceType")
  late String? residenceType;

  @JsonKey(name: "residenceStability")
  late bool? residenceStability;

  ResponseData({required this.residenceType, required this.residenceStability});

  factory ResponseData.fromJson(Map<String, dynamic> json) =>
      _$ResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseDataToJson(this);
}
