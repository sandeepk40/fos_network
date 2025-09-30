// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'existing_customer_check_save_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExistingCustomerCheckSaveRequest _$ExistingCustomerCheckSaveRequestFromJson(
        Map<String, dynamic> json) =>
    ExistingCustomerCheckSaveRequest(
      contractType: json['contractType'] as String?,
      searchParameterType: json['searchParameterType'] as String?,
      searchParameterValue: json['searchParameterValue'] as String?,
      leadId: json['leadId'] as String?,
      persona: json['persona'] as String?,
      customerType: json['customerType'] as String?,
      eccCustomerDetails: (json['eccCustomerDetails'] as List<dynamic>?)
          ?.map((e) => EccCustomerDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExistingCustomerCheckSaveRequestToJson(
        ExistingCustomerCheckSaveRequest instance) =>
    <String, dynamic>{
      'contractType': instance.contractType,
      'searchParameterType': instance.searchParameterType,
      'searchParameterValue': instance.searchParameterValue,
      'leadId': instance.leadId,
      'persona': instance.persona,
      'customerType': instance.customerType,
      'eccCustomerDetails': instance.eccCustomerDetails,
    };

EccCustomerDetails _$EccCustomerDetailsFromJson(Map<String, dynamic> json) =>
    EccCustomerDetails(
      customerType: json['customerType'] as String?,
      customerId: json['customerId'] as String?,
      customerName: json['customerName'] as String?,
      contractNumber: json['contractNumber'] as String?,
      mobileNo: json['mobileNo'] as String?,
      aadharCardNo: json['aadharCardNo'] as String?,
      panCardNo: json['panCardNo'] as String?,
      roleInExistingContract: json['roleInExistingContract'] as String?,
      registrationNumber: json['registrationNumber'] as String?,
      assetName: json['assetName'] as String?,
      kycCompliant: json['kycCompliant'] as String?,
      dateOfBirth: json['dateOfBirth'] as String?,
      gender: json['gender'] as String?,
      customerEligibility: json['customerEligibility'] as bool?,
      txnAmt: (json['txnAmt'] as num?)?.toDouble(),
      txnAmt12Mon: (json['txnAmt12Mon'] as num?)?.toDouble(),
      bankAccCustomerName: json['bankAccCustomerName'] as String?,
      debitAccountNo: json['debitAccountNo'] as String?,
      bankName: json['bankName'] as String?,
      beneficiaryName: json['beneficiaryName'] as String?,
      bankAccount: json['bankAccount'] as String?,
      eccSelectedAs: json['eccSelectedAs'] as String?,
      addressDetails: (json['addressDetails'] as List<dynamic>?)
          ?.map((e) => EccAddressDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      isFinancialIncomeIncluded: json['isFinancialIncomeIncluded'] as bool?,
      middleName: json['middleName'] as String?,
      contractStatus: json['contractStatus'] as String?,
    );

Map<String, dynamic> _$EccCustomerDetailsToJson(EccCustomerDetails instance) =>
    <String, dynamic>{
      'customerType': instance.customerType,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'contractNumber': instance.contractNumber,
      'mobileNo': instance.mobileNo,
      'aadharCardNo': instance.aadharCardNo,
      'panCardNo': instance.panCardNo,
      'roleInExistingContract': instance.roleInExistingContract,
      'registrationNumber': instance.registrationNumber,
      'assetName': instance.assetName,
      'kycCompliant': instance.kycCompliant,
      'dateOfBirth': instance.dateOfBirth,
      'gender': instance.gender,
      'customerEligibility': instance.customerEligibility,
      'txnAmt': instance.txnAmt,
      'txnAmt12Mon': instance.txnAmt12Mon,
      'bankAccCustomerName': instance.bankAccCustomerName,
      'debitAccountNo': instance.debitAccountNo,
      'bankName': instance.bankName,
      'beneficiaryName': instance.beneficiaryName,
      'bankAccount': instance.bankAccount,
      'eccSelectedAs': instance.eccSelectedAs,
      'addressDetails': instance.addressDetails,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'isFinancialIncomeIncluded': instance.isFinancialIncomeIncluded,
      'middleName': instance.middleName,
      'contractStatus': instance.contractStatus,
    };

EccAddressDetails _$EccAddressDetailsFromJson(Map<String, dynamic> json) =>
    EccAddressDetails(
      pinCode: json['pinCode'] as String?,
      townOrCityOrVillage: json['townOrCityOrVillage'] as String?,
      addressType: json['addressType'] as String?,
      taluk: json['taluk'] as String?,
      district: json['district'] as String?,
      state: json['state'] as String?,
    );

Map<String, dynamic> _$EccAddressDetailsToJson(EccAddressDetails instance) =>
    <String, dynamic>{
      'pinCode': instance.pinCode,
      'townOrCityOrVillage': instance.townOrCityOrVillage,
      'addressType': instance.addressType,
      'taluk': instance.taluk,
      'district': instance.district,
      'state': instance.state,
    };
