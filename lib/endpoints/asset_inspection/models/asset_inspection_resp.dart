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

  @JsonKey(name: "userId")
  final String? userId;

  @JsonKey(name: "leadId")
  final String? leadId;

  @JsonKey(name: "customerId")
  final String? customerId;

  @JsonKey(name: "firstName")
  final String? firstName;

  @JsonKey(name: "lastName")
  final String? lastName;

  @JsonKey(name: "assetCode")
  final String? assetCode;

  @JsonKey(name: "mfgYearMonth")
  final String? mfgYearMonth;

  @JsonKey(name: "registrationNumber")
  final String? registrationNumber;

  @JsonKey(name: "engineNo")
  final String? engineNo;

  @JsonKey(name: "chassisNo")
  final String? chassisNo;

  @JsonKey(name: "serialNo")
  final String? serialNo;

  @JsonKey(name: "assetName")
  final String? assetName;

  @JsonKey(name: "tyreCondition")
  final String? tyreCondition;

  @JsonKey(name: "bodyCondition")
  final String? bodyCondition;

  @JsonKey(name: "colour")
  final String? colour;

  @JsonKey(name: "installationCompleted")
  final String? installationCompleted;

  @JsonKey(name: "odometerReading")
  final int? odometerReading;

  @JsonKey(name: "applicantId")
  final String? applicantId;

  @JsonKey(name: "docUploadId")
  final String? docUploadId;

  @JsonKey(name: "inspectionDocuments")
  List<InspectionDocuments>?  inspectionDocuments;

  AssetInspectionData(
      {this.applicationId,
      this.odometerReading,
      this.userId,
      this.leadId,
      this.customerId,
      this.firstName,
      this.lastName,
      this.assetCode,
      this.assetName,
      this.registrationNumber,
      this.engineNo,
      this.chassisNo,
      this.serialNo,
      this.applicantId,
      this.mfgYearMonth,
      this.tyreCondition,
      this.bodyCondition,
      this.colour,
      this.installationCompleted,
      this.docUploadId,
      this.inspectionDocuments});

  factory AssetInspectionData.fromJson(Map<String, dynamic> json) =>
      _$AssetInspectionDataFromJson(json);

  Map<String, dynamic> toJson() => _$AssetInspectionDataToJson(this);
}

@JsonSerializable()
class InspectionDocuments {
  @JsonKey(name: "documentRefId")
  final String? docRefId;

  @JsonKey(name: "documentId")
  final String? docId;

  InspectionDocuments(this.docRefId, this.docId);

  factory InspectionDocuments.fromJson(Map<String, dynamic> json) =>
      _$InspectionDocumentsFromJson(json);

  Map<String, dynamic> toJson() => _$InspectionDocumentsToJson(this);
}
