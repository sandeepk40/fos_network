import "package:json_annotation/json_annotation.dart";

part "cpc_validation_resp.g.dart";

@JsonSerializable()
class CpcValidationResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late CpcValidationData data;

  CpcValidationResp({required this.status, required this.data});

  factory CpcValidationResp.fromJson(Map<String, dynamic> json) =>
      _$CpcValidationRespFromJson(json);

  Map<String, dynamic> toJson() => _$CpcValidationRespToJson(this);
}

@JsonSerializable()
class CpcValidationData {
  @JsonKey(name: "tvrRemarks")
  late List<TVRRemarks> tvrRemarks;

  @JsonKey(name: "preDoVerifications")
  late List<PreDOVerification> preDoVerifications;

  @JsonKey(name: "date")
  late String date;

  CpcValidationData(
      {required this.tvrRemarks,
      required this.preDoVerifications,
      required this.date});

  factory CpcValidationData.fromJson(Map<String, dynamic> json) =>
      _$CpcValidationDataFromJson(json);

  Map<String, dynamic> toJson() => _$CpcValidationDataToJson(this);
}

@JsonSerializable()
class TVRRemarks {
  @JsonKey(name: "notVerified")
  late List<String> notVerified;

  @JsonKey(name: "applicantId")
  late String? applicantId;

  TVRRemarks({required this.notVerified, required this.applicantId});

  factory TVRRemarks.fromJson(Map<String, dynamic> json) =>
      _$TVRRemarksFromJson(json);

  Map<String, dynamic> toJson() => _$TVRRemarksToJson(this);
}

@JsonSerializable()
class PreDOVerification {
  @JsonKey(name: "cpcRemarks")
  late List<String?> cpcRemarks;

  @JsonKey(name: "recordId")
  late String? recordId;

  PreDOVerification({required this.cpcRemarks, required this.recordId});

  factory PreDOVerification.fromJson(Map<String, dynamic> json) =>
      _$PreDOVerificationFromJson(json);

  Map<String, dynamic> toJson() => _$PreDOVerificationToJson(this);
}
