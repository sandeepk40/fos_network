// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ekyc_submission_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EkycSubmissionReq _$EkycSubmissionReqFromJson(Map<String, dynamic> json) =>
    EkycSubmissionReq(
      leadId: json['leadId'] as String,
      customerId: json['customerId'] as String,
      applicationId: json['applicationId'] as String,
      applicantId: json['applicantId'] as String?,
      mobileNumber: json['mobileNumber'] as String,
      entityType: json['entityType'] as String,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      poi: EkycPoiData.fromJson(json['poi'] as Map<String, dynamic>),
      isPoaSameAsPoi: json['isPoaSameAsPoi'] as bool?,
      reqStatus: json['reqStatus'] as String,
      kycMode: json['kycMode'] as String,
      kycStatus: json['kycStatus'] as String,
      kycRemark: json['kycRemark'] as String?,
      errorCode: json['errorCode'] as String?,
      errorDescription: json['errorDescription'] as String?,
      nameMatchPercentage: (json['nameMatchPercentage'] as num?)?.toInt(),
    );

Map<String, dynamic> _$EkycSubmissionReqToJson(EkycSubmissionReq instance) {
  final val = <String, dynamic>{
    'leadId': instance.leadId,
    'customerId': instance.customerId,
    'applicationId': instance.applicationId,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('applicantId', instance.applicantId);
  val['mobileNumber'] = instance.mobileNumber;
  val['entityType'] = instance.entityType;
  writeNotNull('latitude', instance.latitude);
  writeNotNull('longitude', instance.longitude);
  val['poi'] = instance.poi;
  writeNotNull('isPoaSameAsPoi', instance.isPoaSameAsPoi);
  val['reqStatus'] = instance.reqStatus;
  val['kycMode'] = instance.kycMode;
  val['kycStatus'] = instance.kycStatus;
  writeNotNull('kycRemark', instance.kycRemark);
  writeNotNull('errorCode', instance.errorCode);
  writeNotNull('errorDescription', instance.errorDescription);
  writeNotNull('nameMatchPercentage', instance.nameMatchPercentage);
  return val;
}

EkycPoiData _$EkycPoiDataFromJson(Map<String, dynamic> json) => EkycPoiData(
      customerInfo: EkycCustomerInfo.fromJson(
          json['customerInfo'] as Map<String, dynamic>),
      type: json['type'] as String,
      poiNumber: json['poiNumber'] as String,
      poiDocument: json['poiDocument'] as String,
    );

Map<String, dynamic> _$EkycPoiDataToJson(EkycPoiData instance) =>
    <String, dynamic>{
      'customerInfo': instance.customerInfo,
      'type': instance.type,
      'poiNumber': instance.poiNumber,
      'poiDocument': instance.poiDocument,
    };

EkycCustomerInfo _$EkycCustomerInfoFromJson(Map<String, dynamic> json) =>
    EkycCustomerInfo(
      token: json['token'] as String,
      name: json['name'] as String,
      gender: json['gender'] as String,
      dob: json['dob'] as String,
      pinCode: json['pinCode'] as String,
      address: json['address'] as String,
      code: json['code'] as String,
      ret: json['ret'] as String,
      ts: json['ts'] as String,
      txn: json['txn'] as String,
      ttl: json['ttl'] as String,
      uid: json['uid'] as String,
      careOf: json['careOf'] as String?,
      country: json['country'] as String?,
      district: json['district'] as String?,
      house: json['house'] as String?,
      landmark: json['landmark'] as String?,
      photo: json['photo'] as String?,
      street: json['street'] as String?,
      village: json['village'] as String?,
      subDistrict: json['subDistrict'] as String?,
      postOffice: json['postOffice'] as String?,
    );

Map<String, dynamic> _$EkycCustomerInfoToJson(EkycCustomerInfo instance) {
  final val = <String, dynamic>{
    'token': instance.token,
    'name': instance.name,
    'gender': instance.gender,
    'dob': instance.dob,
    'pinCode': instance.pinCode,
    'address': instance.address,
    'code': instance.code,
    'ret': instance.ret,
    'ts': instance.ts,
    'txn': instance.txn,
    'ttl': instance.ttl,
    'uid': instance.uid,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('photo', instance.photo);
  writeNotNull('street', instance.street);
  writeNotNull('village', instance.village);
  writeNotNull('landmark', instance.landmark);
  writeNotNull('subDistrict', instance.subDistrict);
  writeNotNull('postOffice', instance.postOffice);
  writeNotNull('house', instance.house);
  writeNotNull('district', instance.district);
  writeNotNull('country', instance.country);
  writeNotNull('careOf', instance.careOf);
  return val;
}
