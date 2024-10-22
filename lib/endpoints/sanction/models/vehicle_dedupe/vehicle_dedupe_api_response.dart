import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part 'vehicle_dedupe_api_response.g.dart';

@JsonSerializable()
class VehicleDedupeApiResponse {
  VehicleDedupeApiResponse(
      {required this.status, required this.dataObj, this.errorResponse});

  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final DedupeData? dataObj;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory VehicleDedupeApiResponse.fromJson(Map<String, dynamic> json) =>
      _$VehicleDedupeApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDedupeApiResponseToJson(this);
}

@JsonSerializable()
class DedupeData {
  @JsonKey(name: "data")
  final List<VehicleDedupeMatch> dedupeMatchList;
  final List<MismatchDetails>? mismatchDetails;
  final ArmsData? armsData;

  DedupeData(
      {required this.dedupeMatchList,
      required this.mismatchDetails,
      required this.armsData});

  factory DedupeData.fromJson(Map<String, dynamic> json) =>
      _$DedupeDataFromJson(json);

  Map<String, dynamic> toJson() => _$DedupeDataToJson(this);
}

@JsonSerializable()
class VehicleDedupeMatch {
  @JsonKey(name: "CONTRACT_STATUS")
  final String? contractStatus;
  @JsonKey(name: "Sub_Status_Desc")
  final String? subStatusDesc;
  @JsonKey(name: "vehicleDedupeStatus")
  final String? vehicleDedupeStatus;
  @JsonKey(name: "AFC_RECEIVABLE")
  final String? afcReceivable;
  @JsonKey(name: "AFC_RECEIVED")
  final String? afcReceived;
  @JsonKey(name: "REGNO")
  final String? regNo;
  @JsonKey(name: "MAX_AGE")
  final String? maxAge;
  @JsonKey(name: "HPA_DATE")
  final String? hpaDate;
  @JsonKey(name: "CHSNO")
  final String? chassisNo;
  @JsonKey(name: "ENGNO")
  final String? engineNo;
  @JsonKey(name: "NAME")
  final String? name;
  @JsonKey(name: "OD_AMOUNT")
  final String? odAmount;
  @JsonKey(name: "LOSS_BOOKED")
  final String? lossBooked;
  @JsonKey(name: "Number_of_Instalment_Pending")
  final String? futureMonths;
  @JsonKey(name: "MAX_DPD")
  final String? maxPdp;
  @JsonKey(name: "reportDate") // "reportDate": "2021-09-30 00:00:00
  final String? reportDate;
  @JsonKey(name: "contractNo")
  final String? contractNo;
  @JsonKey(name: "HPA_NO")
  final String? hpaNum;
  @JsonKey(name: "MIS_GROUP_MM")
  final String? assetName;
  @JsonKey(name: "SOH")
  final String? soh;
  @JsonKey(name: "WSERIAL_NO")
  final String? wSerialNo;

  VehicleDedupeMatch(
      {required this.contractStatus,
      required this.subStatusDesc,
      required this.afcReceivable,
      required this.chassisNo,
      required this.engineNo,
      required this.name,
      required this.regNo,
      required this.maxAge,
      required this.hpaDate,
      required this.afcReceived,
      required this.odAmount,
      required this.lossBooked,
      required this.futureMonths,
      required this.maxPdp,
      required this.reportDate,
      required this.contractNo,
      required this.vehicleDedupeStatus,
      required this.hpaNum,
      required this.assetName,
      required this.soh,
      required this.wSerialNo});

  factory VehicleDedupeMatch.fromJson(Map<String, dynamic> json) =>
      _$VehicleDedupeMatchFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDedupeMatchToJson(this);
}

@JsonSerializable()
class MismatchDetails {
  @JsonKey(name: "EngineNo")
  EngineNo? engineNo;
  @JsonKey(name: "ChasisNo")
  EngineNo? chasisNo;

  MismatchDetails({this.engineNo, this.chasisNo});

  factory MismatchDetails.fromJson(Map<String, dynamic> json) =>
      _$MismatchDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$MismatchDetailsToJson(this);
}

@JsonSerializable()
class EngineNo {
  @JsonKey(name: "VahanRecord")
  String? vahanRecord;
  @JsonKey(name: "internalRecord")
  String? internalRecord;

  EngineNo({this.vahanRecord, this.internalRecord});

  factory EngineNo.fromJson(Map<String, dynamic> json) =>
      _$EngineNoFromJson(json);

  Map<String, dynamic> toJson() => _$EngineNoToJson(this);
}

@JsonSerializable()
class ArmsData {
  @JsonKey(name: "result")
  ResultData? result;
  @JsonKey(name: "response_status")
  String? responseStatus;

  ArmsData({this.result, this.responseStatus});

  factory ArmsData.fromJson(Map<String, dynamic> json) =>
      _$ArmsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ArmsDataToJson(this);
}

@JsonSerializable()
class ResultData {

  @JsonKey(name: "DisposalType")
  String? disposalType;
  @JsonKey(name: "DisposalValue")
  String? disposalValue;

  ResultData({this.disposalType, this.disposalValue});

  factory ResultData.fromJson(Map<String, dynamic> json) =>
      _$ResultDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResultDataToJson(this);
}
