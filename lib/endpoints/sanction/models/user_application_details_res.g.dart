// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_application_details_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserApplicationDetailsResp _$UserApplicationDetailsRespFromJson(
        Map<String, dynamic> json) =>
    UserApplicationDetailsResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserApplicationDetailsRespToJson(
        UserApplicationDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      applicationId: json['applicationId'] as String?,
      userId: json['userId'] as String?,
      applicationStatus: json['applicationStatus'] as String?,
      applicationDate: json['applicationDate'] == null
          ? null
          : DateTime.parse(json['applicationDate'] as String),
      applicationModifiedDate: json['applicationModifiedDate'] == null
          ? null
          : DateTime.parse(json['applicationModifiedDate'] as String),
      customerDetails: (json['customerDetails'] as List<dynamic>?)
          ?.map((e) => CustomerDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetInfo: json['assetInfo'] == null
          ? null
          : AssetInfo.fromJson(json['assetInfo'] as Map<String, dynamic>),
      loanInfo: json['loanInfo'] == null
          ? null
          : LoanInfo.fromJson(json['loanInfo'] as Map<String, dynamic>),
      payoutInfo: json['payoutInfo'] == null
          ? null
          : PayoutInfo.fromJson(json['payoutInfo'] as Map<String, dynamic>),
      scorecardResponse: json['scorecardResponse'],
      personalDiscussionResponse: json['personalDiscussionResponse'],
      loanApplication: json['loanApplication'] == null
          ? null
          : LoanApplication.fromJson(
              json['loanApplication'] as Map<String, dynamic>),
      valuationInsuranceDetails: json['valuationInsuranceDetails'] == null
          ? null
          : ValuationInsuranceDetail.fromJson(
              json['valuationInsuranceDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'applicationId': instance.applicationId,
      'userId': instance.userId,
      'applicationStatus': instance.applicationStatus,
      'applicationDate': instance.applicationDate?.toIso8601String(),
      'applicationModifiedDate':
          instance.applicationModifiedDate?.toIso8601String(),
      'customerDetails': instance.customerDetails,
      'assetInfo': instance.assetInfo,
      'loanInfo': instance.loanInfo,
      'payoutInfo': instance.payoutInfo,
      'scorecardResponse': instance.scorecardResponse,
      'personalDiscussionResponse': instance.personalDiscussionResponse,
      'loanApplication': instance.loanApplication,
      'valuationInsuranceDetails': instance.valuationInsuranceDetails,
    };

AssetInfo _$AssetInfoFromJson(Map<String, dynamic> json) => AssetInfo(
      dealerCode: json['dealerCode'] as String?,
      dealerLocationCode: json['dealerLocationCode'] as String?,
      dealerLocation: json['dealerLocation'] as String?,
      assetCode: json['assetCode'] as String?,
      manufacturingYear: json['manufacturingYear'] as String?,
      assetCost: (json['assetCost'] as num?)?.toInt(),
      assetUsage: json['assetUsage'] as String?,
      addOnProducts: (json['addOnProducts'] as List<dynamic>?)
          ?.map((e) => AddOnProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AssetInfoToJson(AssetInfo instance) => <String, dynamic>{
      'dealerCode': instance.dealerCode,
      'dealerLocationCode': instance.dealerLocationCode,
      'dealerLocation': instance.dealerLocation,
      'assetCode': instance.assetCode,
      'manufacturingYear': instance.manufacturingYear,
      'assetCost': instance.assetCost,
      'assetUsage': instance.assetUsage,
      'addOnProducts': instance.addOnProducts,
    };

AddOnProduct _$AddOnProductFromJson(Map<String, dynamic> json) => AddOnProduct(
      type: json['type'] as String?,
      cost: (json['cost'] as num?)?.toInt(),
      financeAmount: (json['financeAmount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AddOnProductToJson(AddOnProduct instance) =>
    <String, dynamic>{
      'type': instance.type,
      'cost': instance.cost,
      'financeAmount': instance.financeAmount,
    };

CustomerDetail _$CustomerDetailFromJson(Map<String, dynamic> json) =>
    CustomerDetail(
      customerId: json['customerId'] as String?,
      customerType: json['customerType'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      isFinancialIncome: json['isFinancialIncome'] as bool?,
      relationshipWithCustomer: json['relationshipWithCustomer'],
      kycDetails: json['kycDetails'] == null
          ? null
          : KycDetails.fromJson(json['kycDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CustomerDetailToJson(CustomerDetail instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'customerType': instance.customerType,
      'mobileNumber': instance.mobileNumber,
      'isFinancialIncome': instance.isFinancialIncome,
      'relationshipWithCustomer': instance.relationshipWithCustomer,
      'kycDetails': instance.kycDetails,
    };

KycDetails _$KycDetailsFromJson(Map<String, dynamic> json) => KycDetails(
      poiType: json['poiType'] as String?,
      poaType: json['poaType'] as String?,
      isForm60Available: json['isForm60Available'] as bool?,
    );

Map<String, dynamic> _$KycDetailsToJson(KycDetails instance) =>
    <String, dynamic>{
      'poiType': instance.poiType,
      'poaType': instance.poaType,
      'isForm60Available': instance.isForm60Available,
    };

LoanInfo _$LoanInfoFromJson(Map<String, dynamic> json) => LoanInfo(
      requestedLoanAmount: (json['requestedLoanAmount'] as num?)?.toInt(),
      loanTenure: json['loanTenure'] as String?,
      emiFrequency: json['emiFrequency'] as String?,
      dealerSubvention: json['dealerSubvention'] as String?,
      grossFinanceAmount: (json['grossFinanceAmount'] as num?)?.toInt(),
      creditDays: (json['creditDays'] as num?)?.toInt(),
      emiDueDate: json['emiDueDate'] as String?,
      rePayerCustomerId: json['rePayerCustomerId'] as String?,
      repaymentMode: json['repaymentMode'] as String?,
      branchCode: json['branchCode'],
      verticalCode: json['verticalCode'],
      assetOwnership: json['assetOwnership'] as String?,
    );

Map<String, dynamic> _$LoanInfoToJson(LoanInfo instance) => <String, dynamic>{
      'requestedLoanAmount': instance.requestedLoanAmount,
      'loanTenure': instance.loanTenure,
      'emiFrequency': instance.emiFrequency,
      'dealerSubvention': instance.dealerSubvention,
      'grossFinanceAmount': instance.grossFinanceAmount,
      'creditDays': instance.creditDays,
      'emiDueDate': instance.emiDueDate,
      'rePayerCustomerId': instance.rePayerCustomerId,
      'repaymentMode': instance.repaymentMode,
      'branchCode': instance.branchCode,
      'verticalCode': instance.verticalCode,
      'assetOwnership': instance.assetOwnership,
    };

PayoutInfo _$PayoutInfoFromJson(Map<String, dynamic> json) => PayoutInfo(
      primaryPayout: json['primaryPayout'] == null
          ? null
          : PrimaryPayout.fromJson(
              json['primaryPayout'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PayoutInfoToJson(PayoutInfo instance) =>
    <String, dynamic>{
      'primaryPayout': instance.primaryPayout,
    };

PrimaryPayout _$PrimaryPayoutFromJson(Map<String, dynamic> json) =>
    PrimaryPayout(
      type: json['type'] as String?,
      name: json['name'] as String?,
      code: json['code'] as String?,
      ploughBack: (json['ploughBack'] as num?)?.toInt(),
      salesmanPayout: (json['salesmanPayout'] as List<dynamic>?)
          ?.map((e) => SalesmanPayout.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PrimaryPayoutToJson(PrimaryPayout instance) =>
    <String, dynamic>{
      'type': instance.type,
      'name': instance.name,
      'code': instance.code,
      'ploughBack': instance.ploughBack,
      'salesmanPayout': instance.salesmanPayout,
    };

SalesmanPayout _$SalesmanPayoutFromJson(Map<String, dynamic> json) =>
    SalesmanPayout(
      code: json['code'] as String?,
      payoutAmount: (json['payoutAmount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SalesmanPayoutToJson(SalesmanPayout instance) =>
    <String, dynamic>{
      'code': instance.code,
      'payoutAmount': instance.payoutAmount,
    };

LoanApplication _$LoanApplicationFromJson(Map<String, dynamic> json) =>
    LoanApplication(
      id: json['id'] as String?,
    );

Map<String, dynamic> _$LoanApplicationToJson(LoanApplication instance) =>
    <String, dynamic>{
      'id': instance.id,
    };

ValuationInsuranceDetail _$ValuationInsuranceDetailFromJson(
        Map<String, dynamic> json) =>
    ValuationInsuranceDetail(
      assetCost: (json['assetCost'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ValuationInsuranceDetailToJson(
        ValuationInsuranceDetail instance) =>
    <String, dynamic>{
      'assetCost': instance.assetCost,
    };
