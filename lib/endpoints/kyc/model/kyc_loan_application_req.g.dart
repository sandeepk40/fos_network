// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_loan_application_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KycLoanApplicationReq _$KycLoanApplicationReqFromJson(
        Map<String, dynamic> json) =>
    KycLoanApplicationReq(
      applicantId: json['applicantId'] as String,
      leadId: json['leadId'] as String,
      customerId: json['customerId'] as String,
      mobileNumber: json['mobileNumber'] as String,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      applicationId: json['applicationId'] as String,
      pan: PanDetails.fromJson(json['pan'] as Map<String, dynamic>),
      poa: ProofOfAddress.fromJson(json['poa'] as Map<String, dynamic>),
      poi: ProofOfIdentity.fromJson(json['poi'] as Map<String, dynamic>),
      isForm60: json['isForm60'] as bool,
      kycMode: $enumDecodeNullable(_$KycModeEnumMap, json['kycMode']),
      errorDescription: json['errorDescription'] as String?,
    )
      ..errorCode = json['errorCode'] as String?
      ..reqStatus = $enumDecodeNullable(_$ReqStutusEnumMap, json['reqStatus'])
      ..kycStatus = $enumDecodeNullable(_$KycStatusEnumMap, json['kycStatus'])
      ..kycRemark = json['kycRemark'] as String?
      ..entityType = json['entityType'] as String;

Map<String, dynamic> _$KycLoanApplicationReqToJson(
    KycLoanApplicationReq instance) {
  final val = <String, dynamic>{
    'leadId': instance.leadId,
    'applicantId': instance.applicantId,
    'mobileNumber': instance.mobileNumber,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('latitude', instance.latitude);
  writeNotNull('longitude', instance.longitude);
  val['customerId'] = instance.customerId;
  val['applicationId'] = instance.applicationId;
  val['pan'] = instance.pan;
  val['poa'] = instance.poa;
  val['poi'] = instance.poi;
  val['isForm60'] = instance.isForm60;
  writeNotNull('errorCode', instance.errorCode);
  writeNotNull('errorDescription', instance.errorDescription);
  writeNotNull('reqStatus', _$ReqStutusEnumMap[instance.reqStatus]);
  writeNotNull('kycStatus', _$KycStatusEnumMap[instance.kycStatus]);
  writeNotNull('kycMode', _$KycModeEnumMap[instance.kycMode]);
  writeNotNull('kycRemark', instance.kycRemark);
  val['entityType'] = instance.entityType;
  return val;
}

const _$KycModeEnumMap = {
  KycMode.manual: 'manual',
  KycMode.otp: 'otp',
  KycMode.biometric: 'biometric',
};

const _$ReqStutusEnumMap = {
  ReqStutus.success: 'success',
  ReqStutus.failure: 'failure',
};

const _$KycStatusEnumMap = {
  KycStatus.Online: 'Online',
  KycStatus.Manual: 'Manual',
};

ProofOfIdentity _$ProofOfIdentityFromJson(Map<String, dynamic> json) =>
    ProofOfIdentity(
      type: json['type'] as String,
      poiNumber: json['poiNumber'] as String,
      customerInfo: json['customerInfo'] == null
          ? null
          : CustomerInfo.fromJson(json['customerInfo'] as Map<String, dynamic>),
      poiValidity: json['poiValidity'] as String?,
      poiDocument: json['poiDocument'] as String?,
      isOsv: json['isOsv'] as bool?,
      dob: json['dob'] as String?,
    );

Map<String, dynamic> _$ProofOfIdentityToJson(ProofOfIdentity instance) {
  final val = <String, dynamic>{
    'type': instance.type,
    'poiNumber': instance.poiNumber,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('customerInfo', instance.customerInfo);
  writeNotNull('poiDocument', instance.poiDocument);
  writeNotNull('poiValidity', instance.poiValidity);
  writeNotNull('dob', instance.dob);
  writeNotNull('isOsv', instance.isOsv);
  return val;
}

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

Map<String, dynamic> _$ProofOfAddressToJson(ProofOfAddress instance) {
  final val = <String, dynamic>{
    'type': instance.type,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('customerInfo', instance.customerInfo);
  val['poaNumber'] = instance.poaNumber;
  writeNotNull('poaDocument', instance.poaDocument);
  writeNotNull('poaValidity', instance.poaValidity);
  writeNotNull('poaDob', instance.poaDob);
  writeNotNull('poaFileNumber', instance.poaFileNumber);
  writeNotNull('isOsv', instance.isOsv);
  return val;
}

PanDetails _$PanDetailsFromJson(Map<String, dynamic> json) => PanDetails(
      panNumber: json['panNumber'] as String?,
    );

Map<String, dynamic> _$PanDetailsToJson(PanDetails instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('panNumber', instance.panNumber);
  return val;
}

CustomerInfo _$CustomerInfoFromJson(Map<String, dynamic> json) => CustomerInfo(
      token: json['token'] as String,
      name: json['name'] as String,
      gender: json['gender'] as String,
      dob: json['dob'] as String?,
      pinCode: json['pinCode'] as String,
      address: json['address'] as String,
      adhaar: json['adhaar'] as String?,
      txn: json['txn'] as String?,
      code: json['code'] as String?,
      ts: json['ts'] as String?,
      photo: json['photo'] as String?,
      ttl: json['ttl'] as String?,
      ret: json['ret'] as String?,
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
      'adhaar': instance.adhaar,
      'ret': instance.ret,
      'ttl': instance.ttl,
    };
