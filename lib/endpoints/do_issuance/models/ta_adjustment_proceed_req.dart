import "package:json_annotation/json_annotation.dart";

part "ta_adjustment_proceed_req.g.dart";

@JsonSerializable()
class TaAdjustmentProceedReq {
  @JsonKey(name: "vertical")
  String? vertical;

  @JsonKey(name: "disbursementType")
  String? disbursementType;

  @JsonKey(name: "disbursementTo")
  String? disbursementTo;

  @JsonKey(name: "deviationLvl")
  String? deviationLvl;

  @JsonKey(name: "deviationRemark")
  String? deviationRemark;

  @JsonKey(name: "holdDisbursement")
  String? holdDisbursement;

  @JsonKey(name: "holdType")
  String? holdType;

  @JsonKey(name: "holdValue")
  String? holdValue;

  @JsonKey(name: "docUploadId")
  String? docUploadId;

  @JsonKey(name: "assetInspectionStatus")
  String? assetInspectionStatus;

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

  @JsonKey(name: "branchName")
  String? branchName;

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
