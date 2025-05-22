// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cpc_validation_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CpcValidationResp _$CpcValidationRespFromJson(Map<String, dynamic> json) =>
    CpcValidationResp(
      status: json['status'] as String,
      data: CpcValidationData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CpcValidationRespToJson(CpcValidationResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

CpcValidationData _$CpcValidationDataFromJson(Map<String, dynamic> json) =>
    CpcValidationData(
      tvrRemarks: (json['tvrRemarks'] as List<dynamic>)
          .map((e) => TVRRemarks.fromJson(e as Map<String, dynamic>))
          .toList(),
      preDoVerifications: (json['preDoVerifications'] as List<dynamic>?)
          ?.map((e) => PreDOVerification.fromJson(e as Map<String, dynamic>))
          .toList(),
      disbursementRemarks: (json['disbursementRemarks'] as List<dynamic>?)
          ?.map((e) => DisbursementRemarks.fromJson(e as Map<String, dynamic>))
          .toList(),
      date: json['date'] as String,
    );

Map<String, dynamic> _$CpcValidationDataToJson(CpcValidationData instance) =>
    <String, dynamic>{
      'tvrRemarks': instance.tvrRemarks,
      'preDoVerifications': instance.preDoVerifications,
      'disbursementRemarks': instance.disbursementRemarks,
      'date': instance.date,
    };

TVRRemarks _$TVRRemarksFromJson(Map<String, dynamic> json) => TVRRemarks(
      notVerified: (json['notVerified'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      applicantId: json['applicantId'] as String?,
      sectionName: json['sectionName'] as String?,
    );

Map<String, dynamic> _$TVRRemarksToJson(TVRRemarks instance) =>
    <String, dynamic>{
      'notVerified': instance.notVerified,
      'applicantId': instance.applicantId,
      'sectionName': instance.sectionName,
    };

PreDOVerification _$PreDOVerificationFromJson(Map<String, dynamic> json) =>
    PreDOVerification(
      customerId: json['customerId'] as String?,
      firstName: json['firstName'] as String?,
      middleName: json['middleName'] as String?,
      lastName: json['lastName'] as String?,
      customerType: json['customerType'] as String?,
      count: (json['count'] as num?)?.toInt(),
      cpcRemarks: (json['cpcRemarks'] as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
    );

Map<String, dynamic> _$PreDOVerificationToJson(PreDOVerification instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'lastName': instance.lastName,
      'customerType': instance.customerType,
      'count': instance.count,
      'cpcRemarks': instance.cpcRemarks,
    };

DisbursementRemarks _$DisbursementRemarksFromJson(Map<String, dynamic> json) =>
    DisbursementRemarks(
      customerId: json['customerId'] as String?,
      firstName: json['firstName'] as String?,
      middleName: json['middleName'] as String?,
      lastName: json['lastName'] as String?,
      customerType: json['customerType'] as String?,
      count: (json['count'] as num?)?.toInt(),
      cpcRemarks: (json['cpcRemarks'] as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
    );

Map<String, dynamic> _$DisbursementRemarksToJson(
        DisbursementRemarks instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'lastName': instance.lastName,
      'customerType': instance.customerType,
      'count': instance.count,
      'cpcRemarks': instance.cpcRemarks,
    };
