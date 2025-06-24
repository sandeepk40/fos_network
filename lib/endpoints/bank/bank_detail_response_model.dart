import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "bank_detail_response_model.g.dart";

@JsonSerializable()
class BankDetailResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late BankDetail? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  BankDetailResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory BankDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BankDetailResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$BankDetailResponseModelToJson(this);
}

@JsonSerializable()
class BankDetail {
  @JsonKey(name: "id")
  final String id;

  @JsonKey(name: "bankName", defaultValue: "")
  final String bankName;

  @JsonKey(name: "bankBranch", defaultValue: "")
  final String bankBranch;

  @JsonKey(name: "neftCode", defaultValue: "")
  final String neftCode;

  @JsonKey(name: "bankGroup", defaultValue: "")
  final String bankGroup;

  @JsonKey(name: "rtgsCode")
  final String? rtgsCode;

  @JsonKey(name: "micrCode", defaultValue: "")
  final String micrCode;

  @JsonKey(name: "bankNameCode", defaultValue: "")
  final String bankNameCode;

  @JsonKey(name: "bankBranchCode", defaultValue: "")
  final String bankBranchCode;

  @JsonKey(name: "userId", defaultValue: "")
  final String userId;

  @JsonKey(name: "recStatus", defaultValue: "")
  final String recStatus;

  @JsonKey(name: "paymentType", defaultValue: "")
  final String paymentType;

  @JsonKey(name: "accLenNo", defaultValue: "")
  final String accLenNo;

  @JsonKey(name: "achApplicable")
  final String? achApplicable;

  @JsonKey(name: "accountAggregatorEnabled", defaultValue: false)
  final bool accountAggregatorEnabled;

  @JsonKey(name: "epdfEnabled", defaultValue: false)
  final bool epdfEnabled;

  @JsonKey(name: "fipId", defaultValue: "")
  final String fipId;

  @JsonKey(name: "perfiosInstitutionId", defaultValue: "")
  final String perfiosInstitutionId;

  const BankDetail({
    required this.id,
    required this.bankName,
    required this.bankBranch,
    required this.neftCode,
    required this.bankGroup,
    this.rtgsCode,
    required this.micrCode,
    required this.bankNameCode,
    required this.bankBranchCode,
    required this.userId,
    required this.recStatus,
    required this.paymentType,
    required this.accLenNo,
    this.achApplicable,
    required this.accountAggregatorEnabled,
    required this.epdfEnabled,
    required this.fipId,
    required this.perfiosInstitutionId,
  });

  factory BankDetail.fromJson(Map<String, dynamic> json) =>
      _$BankDetailFromJson(json);

  Map<String, dynamic> toJson() => _$BankDetailToJson(this);
}
