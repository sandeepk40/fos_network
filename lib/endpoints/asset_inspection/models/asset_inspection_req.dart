// import "package:json_annotation/json_annotation.dart";
//
// part "asset_inspection_req.g.dart";
//
// @JsonSerializable()
// class AssetInspectionReq {
//
//   @JsonKey(name: "registrationNumber")
//   late String registrationNumber;
//
//   @JsonKey(name: "engineNo")
//   late String engineNo;
//
//   @JsonKey(name: "chassisNo")
//   late String chassisNo;
//
//   @JsonKey(name: "odometerReading")
//   late String odometerReading;
//
//   @JsonKey(name: "tyreCondition")
//   late String tyreCondition;
//
//   @JsonKey(name: "colour")
//   late String colour;
//
//   AssetInspectionReq(
//       {required this.registrationNumber,
//         required this.engineNo,
//         required this.chassisNo,
//         required this.tyreCondition,
//         required this.colour,
//         required this.odometerReading});
//
//   factory AssetInspectionReq.fromJson(Map<String, dynamic> json) =>
//       _$AssetInspectionReqFromJson(json);
//
//   Map<String, dynamic> toJson() => _$AssetInspectionReqToJson(this);
//
// }