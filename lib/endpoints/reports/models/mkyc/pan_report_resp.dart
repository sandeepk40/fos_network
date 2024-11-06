import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "pan_report_resp.g.dart";

@JsonSerializable()
class PANReportResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  PANReportData? data;

  PANReportResp({required this.status, this.data, this.errorResponse});
//ded
  factory PANReportResp.fromJson(Map<String, dynamic> json) {
    return _$PANReportRespFromJson(json);
  }
}

@JsonSerializable()
class PANReportData {
  @JsonKey(name: "panNumber")
  final String? panNumber;

  @JsonKey(name: "panStatus")
  final String? panStatus;

  @JsonKey(name: "nameMatchingStatus")
  final String? nameMatchingStatus;

  @JsonKey(name: "dobMatchingStatus")
  final String? dobMatchingStatus;

  @JsonKey(name: "aadhaarSeedingStatus")
  final String? aadhaarSeedingStatus;

  @JsonKey(name: "panNameEntered")
  final String? panNameEntered;

  @JsonKey(name: "panDobEntered")
  final String? panDobEntered;

  @JsonKey(name: "panRemarks")
  final String? panRemarks;

  @JsonKey(name: "nameMatchPercentage")
  final String? nameMatchPercentage;

  PANReportData(
      {this.panNumber,
      this.panStatus,
      this.nameMatchingStatus,
      this.dobMatchingStatus,
      this.aadhaarSeedingStatus,
      this.panNameEntered,
      this.panDobEntered,
      this.panRemarks,
      this.nameMatchPercentage,
      });

  factory PANReportData.fromJson(Map<String, dynamic> json) =>
      _$PANReportDataFromJson(json);

  Map<String, dynamic> toJson() => _$PANReportDataToJson(this);
}
