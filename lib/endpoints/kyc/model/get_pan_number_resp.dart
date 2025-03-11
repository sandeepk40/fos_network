import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "get_pan_number_resp.g.dart";

@JsonSerializable()
class GetPanNumberResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  GetPanData data;

  GetPanNumberResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory GetPanNumberResp.fromJson(Map<String, dynamic> json) =>
      _$GetPanNumberRespFromJson(json);

  Map<String, dynamic> toJson() => _$GetPanNumberRespToJson(this);
}

@JsonSerializable()
class GetPanData {
  @JsonKey(name: "panNumber")
  late String panNumber;

  @JsonKey(name: "panNameEntered")
  late String panNameEntered;

  @JsonKey(name: "panDobEntered")
  late String panDobEntered;

  @JsonKey(name: "aadhaarSeedingStatus")
  late String aadhaarSeedingStatus;

  @JsonKey(name: "panRemarks")
  late String panRemarks;

  @JsonKey(name: "panStatus")
  late String panStatus;

  @JsonKey(name: "dobMatchingStatus")
  late String dobMatchingStatus;

  @JsonKey(name: "nameMatchingStatus")
  late String nameMatchingStatus;

  @JsonKey(name: "nameMatchPercentage")
  late String nameMatchPercentage;

  GetPanData(
      {required this.panNumber,
      required this.panNameEntered,
      required this.panDobEntered,
      required this.aadhaarSeedingStatus,
      required this.panRemarks,
      required this.panStatus,
      required this.dobMatchingStatus,
      required this.nameMatchingStatus,
      required this.nameMatchPercentage});

  factory GetPanData.fromJson(Map<String, dynamic> json) =>
      _$GetPanDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetPanDataToJson(this);
}
