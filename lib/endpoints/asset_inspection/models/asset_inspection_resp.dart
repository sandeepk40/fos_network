import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "asset_inspection_resp.g.dart";

@JsonSerializable()
class AssetInspectionResp {
  @JsonKey(name: "status")
  final String? status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final AssetInspectionData? data;

  AssetInspectionResp({this.status, this.errorResponse, this.data});

  factory AssetInspectionResp.fromJson(Map<String, dynamic> json) =>
      _$AssetInspectionRespFromJson(json);

  Map<String, dynamic> toJson() => _$AssetInspectionRespToJson(this);
}

@JsonSerializable()
class AssetInspectionData {
  @JsonKey(name: "applicationId")
  final String? applicationId;

  @JsonKey(name: "mfgYearMonth")
  final String? mfgYearMonth;

  @JsonKey(name: "registrationNumber")
  final String? registrationNumber;

  @JsonKey(name: "engineNo")
  final String? engineNo;

  @JsonKey(name: "chassisNo")
  final String? chassisNo;

  @JsonKey(name: "serialNumber")
  final String? serialNumber;

  @JsonKey(name: "assetName")
  final String? assetName;

  @JsonKey(name: "tyreCondition")
  final String? tyreCondition;

  @JsonKey(name: "colour")
  final String? colour;

  AssetInspectionData(
      {this.applicationId,
      this.assetName,
      this.registrationNumber,
      this.engineNo,
      this.chassisNo,
      this.serialNumber,
      this.mfgYearMonth,
      this.tyreCondition,
      this.colour});

  factory AssetInspectionData.fromJson(Map<String, dynamic> json) =>
      _$AssetInspectionDataFromJson(json);

  Map<String, dynamic> toJson() => _$AssetInspectionDataToJson(this);
}
