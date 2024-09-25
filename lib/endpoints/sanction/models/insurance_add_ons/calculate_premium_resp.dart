import "package:json_annotation/json_annotation.dart";
import "../../../common/error_response.dart";

part "calculate_premium_resp.g.dart";

@JsonSerializable()
class CalculatePremiumResp {
  @JsonKey(name: "data")
  late CalculatePremiumData? data;

  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  CalculatePremiumResp({
    this.data,
    this.errorCode,
    this.errorResponse,
    required this.status,
  });

  factory CalculatePremiumResp.fromJson(Map<String, dynamic> json) =>
      _$CalculatePremiumRespFromJson(json);

  Map<String, dynamic> toJson() => _$CalculatePremiumRespToJson(this);
}

@JsonSerializable()
class CalculatePremiumData {
  CalculatePremiumData({this.masResponse, this.mlsResponse});

  @JsonKey(name: "masResponse")
  final CalculatePremiumDetailsResp? masResponse;

  @JsonKey(name: "mlsResponse")
  final CalculatePremiumDetailsResp? mlsResponse;

  factory CalculatePremiumData.fromJson(Map<String, dynamic> json) =>
      _$CalculatePremiumDataFromJson(json);

  Map<String, dynamic> toJson() => _$CalculatePremiumDataToJson(this);
}

@JsonSerializable()
class CalculatePremiumDetailsResp {
  @JsonKey(name: "premium", defaultValue: 0)
  late double? premium;

  @JsonKey(name: "insuranceCompany", defaultValue: "")
  late String? insuranceCompany;

  @JsonKey(name: "miblProduct", defaultValue: "")
  late String? miblProduct;

  @JsonKey(name: "product", defaultValue: "")
  late String? product;

  @JsonKey(name: "tenureInMonth", defaultValue: 0)
  late int? tenureInMonth;

  @JsonKey(name: "customerAge", defaultValue: 0)
  late int? customerAge;

  @JsonKey(name: "ihmCode", defaultValue: "")
  late String? ihmCode;

  @JsonKey(name: "glCode", defaultValue: "")
  late String? glCode;

  @JsonKey(name: "nonIhmCode", defaultValue: "")
  late String? nonIhmCode;

  @JsonKey(name: "financeAmount", defaultValue: 0)
  late double? financeAmount;

  CalculatePremiumDetailsResp({
    this.premium,
    this.insuranceCompany,
    this.miblProduct,
    this.product,
    this.tenureInMonth,
    this.customerAge,
    this.ihmCode,
    this.glCode,
    this.nonIhmCode,
    this.financeAmount,
  });

  factory CalculatePremiumDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$CalculatePremiumDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$CalculatePremiumDetailsRespToJson(this);
}
