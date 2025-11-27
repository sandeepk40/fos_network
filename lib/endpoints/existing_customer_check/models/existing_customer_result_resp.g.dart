// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'existing_customer_result_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExistingCustomerResultResp _$ExistingCustomerResultRespFromJson(
        Map<String, dynamic> json) =>
    ExistingCustomerResultResp(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : EccResultData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ExistingCustomerResultRespToJson(
        ExistingCustomerResultResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

EccResultData _$EccResultDataFromJson(Map<String, dynamic> json) =>
    EccResultData(
      customerDetails: (json['customerDetails'] as List<dynamic>?)
          ?.map((e) => CustomerDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      customerType: (json['customerType'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      nocStatus: json['nocStatus'] as String?,
    );

Map<String, dynamic> _$EccResultDataToJson(EccResultData instance) =>
    <String, dynamic>{
      'customerDetails': instance.customerDetails,
      'customerType': instance.customerType,
      'nocStatus': instance.nocStatus,
    };

CustomerDetails _$CustomerDetailsFromJson(Map<String, dynamic> json) =>
    CustomerDetails(
      customerId: json['customerId'] as String? ?? '',
      customerType: json['customerType'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      mobileNo: json['mobileNo'] as String? ?? '',
      aadharCardNo: json['aadharCardNo'] as String? ?? '',
      panCardNo: json['panCardNo'] as String? ?? '',
      roleInExistingContract: json['roleInExistingContract'] as String? ?? '',
      registrationNumber: json['registrationNumber'] as String? ?? '',
      assetName: json['assetName'] as String? ?? '',
      kycCompliant: json['kycCompliant'] as String? ?? '',
      dateOfBirth: json['dateOfBirth'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      customerEligibility: json['customerEligibility'] as String? ?? '',
      contractNumber: json['contractNumber'] as String? ?? '',
      txnAmt: (json['txnAmt'] as num?)?.toDouble(),
      txnAmt12Mon: (json['txnAmt12Mon'] as num?)?.toDouble(),
      bankAccCustomerName: json['bankAccCustomerName'] as String?,
      debitAccountNo: json['debitAccountNo'] as String? ?? '',
      bankName: json['bankName'] as String? ?? '',
      beneficiaryName: json['beneficiaryName'] as String? ?? '',
      bankAccount: json['bankAccount'] as String? ?? '',
      eccSelectedAs: json['eccSelectedAs'] as String? ?? '',
      addressDetails: (json['addressDetails'] as List<dynamic>?)
          ?.map((e) => AddressDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      contractType: json['contractType'] as String? ?? '',
      contractStatus: json['contractStatus'] as String? ?? '',
    );

Map<String, dynamic> _$CustomerDetailsToJson(CustomerDetails instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'customerType': instance.customerType,
      'customerName': instance.customerName,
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
      'contractNumber': instance.contractNumber,
      'txnAmt': instance.txnAmt,
      'txnAmt12Mon': instance.txnAmt12Mon,
      'bankAccCustomerName': instance.bankAccCustomerName,
      'debitAccountNo': instance.debitAccountNo,
      'bankName': instance.bankName,
      'beneficiaryName': instance.beneficiaryName,
      'bankAccount': instance.bankAccount,
      'eccSelectedAs': instance.eccSelectedAs,
      'addressDetails': instance.addressDetails,
      'contractType': instance.contractType,
      'contractStatus': instance.contractStatus,
    };

AddressDetails _$AddressDetailsFromJson(Map<String, dynamic> json) =>
    AddressDetails(
      pinCode: json['pinCode'] as String? ?? '',
      townOrCityOrVillage: json['townOrCityOrVillage'] as String? ?? '',
      addressType: json['addressType'] as String? ?? '',
      taluk: json['taluk'] as String? ?? '',
      district: json['district'] as String? ?? '',
      state: json['state'] as String? ?? '',
    );

Map<String, dynamic> _$AddressDetailsToJson(AddressDetails instance) =>
    <String, dynamic>{
      'pinCode': instance.pinCode,
      'townOrCityOrVillage': instance.townOrCityOrVillage,
      'addressType': instance.addressType,
      'taluk': instance.taluk,
      'district': instance.district,
      'state': instance.state,
    };
