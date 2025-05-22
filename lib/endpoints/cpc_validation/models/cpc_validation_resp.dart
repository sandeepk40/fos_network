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
  late List<PreDOVerification>? preDoVerifications;

  @JsonKey(name: "disbursementRemarks")
  late List<DisbursementRemarks>? disbursementRemarks;

  @JsonKey(name: "date")
  late String date;

  CpcValidationData(
      {required this.tvrRemarks,
      required this.preDoVerifications,
        required this.disbursementRemarks,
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

  @JsonKey(name: "sectionName")
  late String? sectionName;

  TVRRemarks(
      {required this.notVerified,
      required this.applicantId,
      required this.sectionName});

  factory TVRRemarks.fromJson(Map<String, dynamic> json) =>
      _$TVRRemarksFromJson(json);

  Map<String, dynamic> toJson() => _$TVRRemarksToJson(this);
}

@JsonSerializable()
class PreDOVerification {
  @JsonKey(name: "customerId")
  String? customerId;

  @JsonKey(name: "firstName")
  String? firstName;

  @JsonKey(name: "middleName")
  String? middleName;

  @JsonKey(name: "lastName")
  String? lastName;

  @JsonKey(name: "customerType")
  String? customerType;

  @JsonKey(name: "count")
  int? count;

  @JsonKey(name: "cpcRemarks")
  List<String?>? cpcRemarks;

  PreDOVerification({
    this.customerId,
    this.firstName,
    this.middleName,
    this.lastName,
    this.customerType,
    this.count,
    this.cpcRemarks,
  });

  factory PreDOVerification.fromJson(Map<String, dynamic> json) =>
      _$PreDOVerificationFromJson(json);

  Map<String, dynamic> toJson() => _$PreDOVerificationToJson(this);
}

@JsonSerializable()
class DisbursementRemarks {
  @JsonKey(name: "customerId")
  String? customerId;

  @JsonKey(name: "firstName")
  String? firstName;

  @JsonKey(name: "middleName")
  String? middleName;

  @JsonKey(name: "lastName")
  String? lastName;

  @JsonKey(name: "customerType")
  String? customerType;

  @JsonKey(name: "count")
  int? count;

  @JsonKey(name: "cpcRemarks")
  List<String?>? cpcRemarks;

  DisbursementRemarks({
    this.customerId,
    this.firstName,
    this.middleName,
    this.lastName,
    this.customerType,
    this.count,
    this.cpcRemarks,
  });

  factory DisbursementRemarks.fromJson(Map<String, dynamic> json) =>
      _$DisbursementRemarksFromJson(json);

  Map<String, dynamic> toJson() => _$DisbursementRemarksToJson(this);
}
