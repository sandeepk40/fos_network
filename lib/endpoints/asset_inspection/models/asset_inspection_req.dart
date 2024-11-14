import "package:json_annotation/json_annotation.dart";

part "asset_inspection_req.g.dart";

@JsonSerializable()
class AssetInspectionReq {

  @JsonKey(name: "registrationNumber")
  late String? registrationNumber;

  @JsonKey(name: "documentUploadId")
  late String? documentUploadId;

  @JsonKey(name: "engineNo")
  late String? engineNo;

  @JsonKey(name: "chassisNo")
  late String? chassisNo;

  @JsonKey(name: "odometerReading")
  late String? odometerReading;

  @JsonKey(name: "tyreCondition")
  late String? tyreCondition;

  @JsonKey(name: "colour")
  late String? colour;

  AssetInspectionReq(
      {this.registrationNumber,
        this.engineNo,
        this.chassisNo,
        this.tyreCondition,
        this.colour,
        this.documentUploadId,
        this.odometerReading});

  factory AssetInspectionReq.fromJson(Map<String, dynamic> json) =>
      _$AssetInspectionReqFromJson(json);

  Map<String, dynamic> toJson() => _$AssetInspectionReqToJson(this);

}