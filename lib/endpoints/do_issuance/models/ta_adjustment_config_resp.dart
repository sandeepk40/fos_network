import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "ta_adjustment_config_resp.g.dart";

@JsonSerializable()
class TaAdjustmentConfigResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final TaAdjustmentData? taAdjustmentData;

  TaAdjustmentConfigResp(
      {required this.status, this.errorResponse, this.taAdjustmentData});

  factory TaAdjustmentConfigResp.fromJson(Map<String, dynamic> json) =>
      _$TaAdjustmentConfigRespFromJson(json);

  Map<String, dynamic> toJson() => _$TaAdjustmentConfigRespToJson(this);
}

@JsonSerializable()
class TaAdjustmentData {
  @JsonKey(name: "taAdjustmentConfig")
  final TaAdjustmentConfig? taAdjustmentConfig;

  @JsonKey(name: "dealer")
  final DisbursementToData? dealer;

  @JsonKey(name: "oem")
  final DisbursementToData? oem;

  @JsonKey(name: "applicant")
  final DisbursementToData? applicant;

  @JsonKey(name: "coApplicant")
  final DisbursementToData? coApplicant;

  @JsonKey(name: "broker")
  final DisbursementToData? broker;

  TaAdjustmentData(
      {this.taAdjustmentConfig,
      this.dealer,
      this.oem,
      this.broker,
      this.coApplicant,
      this.applicant});

  factory TaAdjustmentData.fromJson(Map<String, dynamic> json) =>
      _$TaAdjustmentDataFromJson(json);

  Map<String, dynamic> toJson() => _$TaAdjustmentDataToJson(this);
}

@JsonSerializable()
class DisbursementToData {
  @JsonKey(name: "accountDetails")
  final AccountDetails? accountDetails;

  @JsonKey(name: "deviationLevel")
  final String? deviationLevel;

  DisbursementToData({this.accountDetails, this.deviationLevel});

  factory DisbursementToData.fromJson(Map<String, dynamic> json) =>
      _$DisbursementToDataFromJson(json);

  Map<String, dynamic> toJson() => _$DisbursementToDataToJson(this);
}

@JsonSerializable()
class TaAdjustmentConfig {
  @JsonKey(name: "dealer")
  late bool? dealer;

  @JsonKey(name: "applicant")
  late bool? applicant;

  @JsonKey(name: "coApplicant")
  late bool? coApplicant;

  @JsonKey(name: "oem")
  late bool? oem;

  @JsonKey(name: "broker")
  late bool? broker;

  @JsonKey(name: "other")
  late bool? other;

  @JsonKey(name: "financier")
  late bool? financier;

  @JsonKey(name: "seller")
  late bool? seller;

  @JsonKey(name: "assetInspected")
  bool? assetInspected;

  @JsonKey(name: "category")
  String? category;

  @JsonKey(name: "persona")
  String? persona;

  @JsonKey(name: "isTaDealer")
  bool? isTaDealer;

  TaAdjustmentConfig({
    this.dealer,
    this.applicant,
    this.coApplicant,
    this.oem,
    this.broker,
    this.other,
    this.seller,
    this.financier,
    this.assetInspected,
    this.category,
    this.persona,
    this.isTaDealer,
  });

  factory TaAdjustmentConfig.fromJson(Map<String, dynamic> json) =>
      _$TaAdjustmentConfigFromJson(json);

  Map<String, dynamic> toJson() => _$TaAdjustmentConfigToJson(this);
}

@JsonSerializable()
class AccountDetails {
  @JsonKey(name: "ifscCode")
  late String? ifscCode;

  @JsonKey(name: "bankName")
  late String? bankName;

  @JsonKey(name: "branch")
  String? branch;

  @JsonKey(name: "accountNumber")
  String? accountNumber;

  @JsonKey(name: "accountHolderName")
  String? accountHolderName;

  @JsonKey(name: "accountType")
  String? accountType;

  AccountDetails(
      {this.accountType,
      this.accountHolderName,
      this.accountNumber,
      this.bankName,
      this.branch,
      this.ifscCode});

  factory AccountDetails.fromJson(Map<String, dynamic> json) =>
      _$AccountDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDetailsToJson(this);
}
