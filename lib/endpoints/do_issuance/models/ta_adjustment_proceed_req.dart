import "package:json_annotation/json_annotation.dart";

part "ta_adjustment_proceed_req.g.dart";

@JsonSerializable()
class TaAdjustmentProceedReq {
  @JsonKey(name: "vertical")
  String? vertical;

  @JsonKey(name: "disbursementType")
  String? disbursementType;

  @JsonKey(name: "disbursementToSelected")
  String? disbursementTo;

  @JsonKey(name: "deviationLvl")
  String? deviationLvl;

  @JsonKey(name: "deviationRemark")
  String? deviationRemark;

  @JsonKey(name: "holdRemark")
  String? holdRemark;

  @JsonKey(name: "beDisbursementRemarks")
  String? beDisbursementRemarks;

  @JsonKey(name: "comment")
  String? comment;

  @JsonKey(name: "holdDisbursement")
  String? holdDisbursement;

  @JsonKey(name: "holdDisbursementAmount")
  String? holdDisbursementAmount;

  @JsonKey(name: "holdDisbursementPercentage")
  String? holdDisbursementPercentage;

  @JsonKey(name: "holdType")
  String? holdType;

  @JsonKey(name: "holdValue")
  int? holdValue;

  @JsonKey(name: "docUploadId")
  String? docUploadId;

  @JsonKey(name: "assetInspectionStatus")
  String? assetInspectionStatus;

  @JsonKey(name: "pennyDropVerifiedDeclaration")
  bool? pennyDropVerifiedDeclaration;

  @JsonKey(name: "bankDetailVerification")
  bool? bankDetailVerification;

  @JsonKey(name: "accountDetails")
  AccountDetailsReq? accountDetails;

  TaAdjustmentProceedReq();

  factory TaAdjustmentProceedReq.fromJson(Map<String, dynamic> json) =>
      _$TaAdjustmentProceedReqFromJson(json);

  Map<String, dynamic> toJson() => _$TaAdjustmentProceedReqToJson(this);
}

@JsonSerializable()
class AccountDetailsReq{

  @JsonKey(name: "ifscCode")
  String? ifscCode;

  @JsonKey(name: "bankName")
  String? bankName;

  @JsonKey(name: "branch")
  String? branch;

  @JsonKey(name: "accountNumber")
  String? accountNumber;

  @JsonKey(name: "accountHolderName")
  String? accountHolderName;

  @JsonKey(name: "accountType")
  String? accountType;

  AccountDetailsReq();

  factory AccountDetailsReq.fromJson(Map<String, dynamic> json) =>
      _$AccountDetailsReqFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDetailsReqToJson(this);

}
