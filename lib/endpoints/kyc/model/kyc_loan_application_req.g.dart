// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_loan_application_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KycLoanApplicationReq _$KycLoanApplicationReqFromJson(
        Map<String, dynamic> json) =>
    KycLoanApplicationReq(
      customerId: json['customerId'] as String,
      applicationId: json['applicationId'] as String,
      pan: PanDetails.fromJson(json['pan'] as Map<String, dynamic>),
      poa: ProofOfAddress.fromJson(json['poa'] as Map<String, dynamic>),
      poi: ProofOfIdentity.fromJson(json['poi'] as Map<String, dynamic>),
      isForm60: json['isForm60'] as bool,
    );

Map<String, dynamic> _$KycLoanApplicationReqToJson(
        KycLoanApplicationReq instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'applicationId': instance.applicationId,
      'pan': instance.pan,
      'poa': instance.poa,
      'poi': instance.poi,
      'isForm60': instance.isForm60,
    };

ProofOfIdentity _$ProofOfIdentityFromJson(Map<String, dynamic> json) =>
    ProofOfIdentity(
      type: json['type'] as String,
      poiNumber: json['poiNumber'] as String,
      customerInfo:
          CustomerInfo.fromJson(json['customerInfo'] as Map<String, dynamic>),
      poiValidity: json['poiValidity'] as String?,
      poiDocument: json['poiDocument'] as String?,
      isOsv: json['isOsv'] as bool?,
      dob: json['dob'] as String?,
    );

Map<String, dynamic> _$ProofOfIdentityToJson(ProofOfIdentity instance) =>
    <String, dynamic>{
      'type': instance.type,
      'poiNumber': instance.poiNumber,
      'customerInfo': instance.customerInfo,
      if (instance.poiDocument case final value?) 'poiDocument': value,
      if (instance.poiValidity case final value?) 'poiValidity': value,
      if (instance.dob case final value?) 'dob': value,
      if (instance.isOsv case final value?) 'isOsv': value,
    };

ProofOfAddress _$ProofOfAddressFromJson(Map<String, dynamic> json) =>
    ProofOfAddress(
      type: json['type'] as String,
      customerInfo: json['customerInfo'] == null
          ? null
          : CustomerInfo.fromJson(json['customerInfo'] as Map<String, dynamic>),
      poaNumber: json['poaNumber'] as String,
      poaValidity: json['poaValidity'] as String?,
      poaDocument: json['poaDocument'] as String?,
      isOsv: json['isOsv'] as bool?,
      poaDob: json['poaDob'] as String?,
      poaFileNumber: json['poaFileNumber'] as String?,
    );

Map<String, dynamic> _$ProofOfAddressToJson(ProofOfAddress instance) =>
    <String, dynamic>{
      'type': instance.type,
      if (instance.customerInfo case final value?) 'customerInfo': value,
      'poaNumber': instance.poaNumber,
      if (instance.poaDocument case final value?) 'poaDocument': value,
      if (instance.poaValidity case final value?) 'poaValidity': value,
      if (instance.poaDob case final value?) 'poaDob': value,
      if (instance.poaFileNumber case final value?) 'poaFileNumber': value,
      if (instance.isOsv case final value?) 'isOsv': value,
    };

PanDetails _$PanDetailsFromJson(Map<String, dynamic> json) => PanDetails(
      panNumber: json['panNumber'] as String?,
    );

Map<String, dynamic> _$PanDetailsToJson(PanDetails instance) =>
    <String, dynamic>{
      if (instance.panNumber case final value?) 'panNumber': value,
    };

CustomerInfo _$CustomerInfoFromJson(Map<String, dynamic> json) => CustomerInfo(
      token: json['token'] as String,
      name: json['name'] as String,
      gender: json['gender'] as String,
      dob: json['dob'] as String,
      pinCode: json['pinCode'] as String,
      address: json['address'] as String,
      txn: json['txn'] as String?,
      code: json['code'] as String?,
      ts: json['ts'] as String?,
      photo: json['photo'] as String?,
    );

Map<String, dynamic> _$CustomerInfoToJson(CustomerInfo instance) =>
    <String, dynamic>{
      'token': instance.token,
      'name': instance.name,
      'gender': instance.gender,
      'dob': instance.dob,
      'pinCode': instance.pinCode,
      'address': instance.address,
      'code': instance.code,
      'ts': instance.ts,
      'txn': instance.txn,
      'photo': instance.photo,
    };
