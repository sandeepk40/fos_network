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

  @JsonKey(name: "serialNumber")
  late String? serialNumber;

 @JsonKey(name: "bodyCondition")
  late String? bodyCondition;

  @JsonKey(name: "odometerReading")
  late String? odometerReading;

  @JsonKey(name: "tyreCondition")
  late String? tyreCondition;

  @JsonKey(name: "colour")
  late String? colour;

  @JsonKey(name: "installationCompleted")
  late String? installationCompleted;

  AssetInspectionReq(
      {this.registrationNumber,
      this.engineNo,
      this.chassisNo,
      this.serialNumber,
      this.bodyCondition,
      this.tyreCondition,
      this.colour,
      this.documentUploadId,
      this.odometerReading,
      this.installationCompleted});

  factory AssetInspectionReq.fromJson(Map<String, dynamic> json) =>
      _$AssetInspectionReqFromJson(json);

  Map<String, dynamic> toJson() => _$AssetInspectionReqToJson(this);
}
