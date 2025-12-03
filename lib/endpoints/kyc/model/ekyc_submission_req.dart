import "package:json_annotation/json_annotation.dart";

part "ekyc_submission_req.g.dart";

@JsonSerializable(includeIfNull: false)
class EkycSubmissionReq {
  final String leadId;
  final String customerId;
  final String applicationId;
  final String? applicantId;
  final String mobileNumber;
  final String entityType;
  final String? latitude;
  final String? longitude;
  final EkycPoiData poi;
  final bool? isPoaSameAsPoi;
  final String reqStatus;
  final String kycMode;
  final String kycStatus;
  final String? kycRemark;
  final String? errorCode;
  final String? errorDescription;
  final int? nameMatchPercentage;

  EkycSubmissionReq({
    required this.leadId,
    required this.customerId,
    required this.applicationId,
    this.applicantId,
    required this.mobileNumber,
    required this.entityType,
    this.latitude,
    this.longitude,
    required this.poi,
    this.isPoaSameAsPoi,
    required this.reqStatus,
    required this.kycMode,
    required this.kycStatus,
    this.kycRemark,
    this.errorCode,
    this.errorDescription,
    this.nameMatchPercentage
  });

  factory EkycSubmissionReq.fromJson(Map<String, dynamic> json) =>
      _$EkycSubmissionReqFromJson(json);

  Map<String, dynamic> toJson() => _$EkycSubmissionReqToJson(this);
}

@JsonSerializable(includeIfNull: false)
class EkycPoiData {
  final EkycCustomerInfo customerInfo;
  final String type;
  final String poiNumber;
  final String poiDocument;

  EkycPoiData({
    required this.customerInfo,
    required this.type,
    required this.poiNumber,
    required this.poiDocument,
  });

  factory EkycPoiData.fromJson(Map<String, dynamic> json) =>
      _$EkycPoiDataFromJson(json);

  Map<String, dynamic> toJson() => _$EkycPoiDataToJson(this);
}

@JsonSerializable(includeIfNull: false)
class EkycCustomerInfo {
  final String token;
  final String name;
  final String gender;
  final String dob;
  final String pinCode;
  final String address;
  final String code;
  final String ret;
  final String ts;
  final String txn;
  final String ttl;
  final String uid;
  final String? photo;
  final String? street;
  final String? village;
  final String? landmark;
  final String? subDistrict;
  final String? postOffice;
  final String? house;
  final String? district;
  final String? country;
  final String? careOf;

  EkycCustomerInfo({
    required this.token,
    required this.name,
    required this.gender,
    required this.dob,
    required this.pinCode,
    required this.address,
    required this.code,
    required this.ret,
    required this.ts,
    required this.txn,
    required this.ttl,
    required this.uid,
    this.careOf,
    this.country,
    this.district,
    this.house,
    this.landmark,
    this.photo,
    this.street,
    this.village,
    this.subDistrict,
    this.postOffice,
  });

  factory EkycCustomerInfo.fromJson(Map<String, dynamic> json) =>
      _$EkycCustomerInfoFromJson(json);

  Map<String, dynamic> toJson() => _$EkycCustomerInfoToJson(this);
}
