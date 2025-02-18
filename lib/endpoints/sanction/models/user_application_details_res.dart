import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "user_application_details_res.g.dart";

@JsonSerializable()
class UserApplicationDetailsResp {
  UserApplicationDetailsResp(
      {required this.status, this.data, this.errorResponse});

  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "data")
  final Data? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory UserApplicationDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$UserApplicationDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$UserApplicationDetailsRespToJson(this);
}

@JsonSerializable()
class Data {
  Data(
      {required this.applicationId,
      required this.userId,
      required this.applicationStatus,
      required this.applicationDate,
      required this.applicationModifiedDate,
      required this.customerDetails,
      required this.assetInfo,
      required this.loanInfo,
      required this.payoutInfo,
      required this.scorecardResponse,
      required this.personalDiscussionResponse,
      required this.loanApplication,
      this.valuationInsuranceDetails});

  @JsonKey(name: "applicationId")
  final String? applicationId;
  @JsonKey(name: "userId")
  final String? userId;
  @JsonKey(name: "applicationStatus")
  final String? applicationStatus;
  @JsonKey(name: "applicationDate")
  final DateTime? applicationDate;
  @JsonKey(name: "applicationModifiedDate")
  final DateTime? applicationModifiedDate;
  @JsonKey(name: "customerDetails")
  final List<CustomerDetail>? customerDetails;
  @JsonKey(name: "assetInfo")
  final AssetInfo? assetInfo;
  @JsonKey(name: "loanInfo")
  final LoanInfo? loanInfo;
  @JsonKey(name: "payoutInfo")
  final PayoutInfo? payoutInfo;
  @JsonKey(name: "scorecardResponse")
  final dynamic scorecardResponse;
  @JsonKey(name: "personalDiscussionResponse")
  final dynamic personalDiscussionResponse;
  @JsonKey(name: "loanApplication")
  final LoanApplication? loanApplication;
  @JsonKey(name: "valuationInsuranceDetails")
  final ValuationInsuranceDetail? valuationInsuranceDetails;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class AssetInfo {
  AssetInfo({
    required this.dealerCode,
    required this.dealerLocationCode,
    required this.dealerLocation,
    required this.assetCode,
    required this.manufacturingYear,
    required this.assetCost,
    required this.assetUsage,
    required this.addOnProducts,
  });

  @JsonKey(name: "dealerCode")
  final String? dealerCode;
  @JsonKey(name: "dealerLocationCode")
  final String? dealerLocationCode;
  @JsonKey(name: "dealerLocation")
  final String? dealerLocation;
  @JsonKey(name: "assetCode")
  final String? assetCode;
  @JsonKey(name: "manufacturingYear")
  final String? manufacturingYear;
  @JsonKey(name: "assetCost")
  final int? assetCost;
  @JsonKey(name: "assetUsage")
  final String? assetUsage;
  @JsonKey(name: "addOnProducts")
  final List<AddOnProduct>? addOnProducts;

  factory AssetInfo.fromJson(Map<String, dynamic> json) =>
      _$AssetInfoFromJson(json);

  Map<String, dynamic> toJson() => _$AssetInfoToJson(this);

  Map<String, dynamic> keyValueResult() {
    Map<String, String> addOnsMap = {};

    if (addOnProducts != null) {
      for (final addOn in addOnProducts ?? <AddOnProduct>[]) {
        final key = addOn.type ?? "";
        if (key.isNotEmpty) {
          addOnsMap[key] = addOn.cost?.toString() ?? "";
        }
      }
    }

    return {
      "dealer_broker_name": "",
      "dealer_location": "",
      "asset_name": "",
      "manufacturing_year": manufacturingYear ?? "",
      "asset_cost": assetCost?.toString() ?? "",
      "add_on_asset_requirement":
          addOnProducts?.isNotEmpty == true ? "Yes" : "No",
      if (addOnsMap.isNotEmpty == true) "add_ons": addOnsMap,
      "asset_usage": assetUsage ?? "",
    };
  }
}

@JsonSerializable()
class AddOnProduct {
  AddOnProduct({
    required this.type,
    required this.cost,
    required this.financeAmount,
  });

  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "cost")
  final int? cost;
  @JsonKey(name: "financeAmount")
  final int? financeAmount;

  factory AddOnProduct.fromJson(Map<String, dynamic> json) =>
      _$AddOnProductFromJson(json);

  Map<String, dynamic> toJson() => _$AddOnProductToJson(this);
}

@JsonSerializable()
class CustomerDetail {
  CustomerDetail({
    required this.customerId,
    required this.customerType,
    required this.mobileNumber,
    required this.isFinancialIncome,
    required this.relationshipWithCustomer,
    required this.kycDetails,
  });

  @JsonKey(name: "customerId")
  final String? customerId;
  @JsonKey(name: "customerType")
  final String? customerType;
  @JsonKey(name: "mobileNumber")
  final String? mobileNumber;
  @JsonKey(name: "isFinancialIncome")
  final bool? isFinancialIncome;
  @JsonKey(name: "relationshipWithCustomer")
  final dynamic relationshipWithCustomer;
  @JsonKey(name: "kycDetails")
  final KycDetails? kycDetails;

  factory CustomerDetail.fromJson(Map<String, dynamic> json) =>
      _$CustomerDetailFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerDetailToJson(this);
}

@JsonSerializable()
class KycDetails {
  KycDetails({
    required this.poiType,
    required this.poaType,
    required this.isForm60Available,
  });

  @JsonKey(name: "poiType")
  final String? poiType;
  @JsonKey(name: "poaType")
  final String? poaType;
  @JsonKey(name: "isForm60Available")
  final bool? isForm60Available;

  factory KycDetails.fromJson(Map<String, dynamic> json) =>
      _$KycDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$KycDetailsToJson(this);
}

@JsonSerializable()
class LoanInfo {
  LoanInfo({
    required this.requestedLoanAmount,
    required this.loanTenure,
    required this.emiFrequency,
    required this.dealerSubvention,
    required this.grossFinanceAmount,
    required this.creditDays,
    required this.emiDueDate,
    required this.rePayerCustomerId,
    required this.repaymentMode,
    required this.branchCode,
    required this.verticalCode,
    required this.assetOwnership,
  });

  @JsonKey(name: "requestedLoanAmount")
  final int? requestedLoanAmount;
  @JsonKey(name: "loanTenure")
  final String? loanTenure;
  @JsonKey(name: "emiFrequency")
  final String? emiFrequency;
  @JsonKey(name: "dealerSubvention")
  final String? dealerSubvention;
  @JsonKey(name: "grossFinanceAmount")
  final int? grossFinanceAmount;
  @JsonKey(name: "creditDays")
  final int? creditDays;
  @JsonKey(name: "emiDueDate")
  final String? emiDueDate;
  @JsonKey(name: "rePayerCustomerId")
  final String? rePayerCustomerId;
  @JsonKey(name: "repaymentMode")
  final String? repaymentMode;
  @JsonKey(name: "branchCode")
  final dynamic branchCode;
  @JsonKey(name: "verticalCode")
  final dynamic verticalCode;
  @JsonKey(name: "assetOwnership")
  final String? assetOwnership;

  factory LoanInfo.fromJson(Map<String, dynamic> json) =>
      _$LoanInfoFromJson(json);

  Map<String, dynamic> toJson() => _$LoanInfoToJson(this);
}

@JsonSerializable()
class PayoutInfo {
  PayoutInfo({
    required this.primaryPayout,
  });

  @JsonKey(name: "primaryPayout")
  final PrimaryPayout? primaryPayout;

  factory PayoutInfo.fromJson(Map<String, dynamic> json) =>
      _$PayoutInfoFromJson(json);

  Map<String, dynamic> toJson() => _$PayoutInfoToJson(this);
}

@JsonSerializable()
class PrimaryPayout {
  PrimaryPayout({
    required this.type,
    required this.name,
    required this.code,
    required this.ploughBack,
    required this.salesmanPayout,
  });

  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "code")
  final String? code;
  @JsonKey(name: "ploughBack")
  final int? ploughBack;
  @JsonKey(name: "salesmanPayout")
  final List<SalesmanPayout>? salesmanPayout;

  factory PrimaryPayout.fromJson(Map<String, dynamic> json) =>
      _$PrimaryPayoutFromJson(json);

  Map<String, dynamic> toJson() => _$PrimaryPayoutToJson(this);
}

@JsonSerializable()
class SalesmanPayout {
  SalesmanPayout({
    required this.code,
    required this.payoutAmount,
  });

  @JsonKey(name: "code")
  final String? code;
  @JsonKey(name: "payoutAmount")
  final int? payoutAmount;

  factory SalesmanPayout.fromJson(Map<String, dynamic> json) =>
      _$SalesmanPayoutFromJson(json);

  Map<String, dynamic> toJson() => _$SalesmanPayoutToJson(this);
}

@JsonSerializable()
class LoanApplication {
  LoanApplication({
    required this.id,
  });

  @JsonKey(name: "id")
  final String? id;

  factory LoanApplication.fromJson(Map<String, dynamic> json) =>
      _$LoanApplicationFromJson(json);

  Map<String, dynamic> toJson() => _$LoanApplicationToJson(this);
}

@JsonSerializable()
class ValuationInsuranceDetail {
  ValuationInsuranceDetail({
    required this.assetCost,
  });

  @JsonKey(name: "assetCost")
  final int? assetCost;

  factory ValuationInsuranceDetail.fromJson(Map<String, dynamic> json) =>
      _$ValuationInsuranceDetailFromJson(json);

  Map<String, dynamic> toJson() => _$ValuationInsuranceDetailToJson(this);
}
