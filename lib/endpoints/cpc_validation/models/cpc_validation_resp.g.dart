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
      preDoVerifications: (json['preDoVerifications'] as List<dynamic>)
          .map((e) => PreDOVerification.fromJson(e as Map<String, dynamic>))
          .toList(),
      date: json['date'] as String,
    );

Map<String, dynamic> _$CpcValidationDataToJson(CpcValidationData instance) =>
    <String, dynamic>{
      'tvrRemarks': instance.tvrRemarks,
      'preDoVerifications': instance.preDoVerifications,
      'date': instance.date,
    };

TVRRemarks _$TVRRemarksFromJson(Map<String, dynamic> json) => TVRRemarks(
      notVerified: (json['notVerified'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      applicantId: json['applicantId'] as String?,
    );

Map<String, dynamic> _$TVRRemarksToJson(TVRRemarks instance) =>
    <String, dynamic>{
      'notVerified': instance.notVerified,
      'applicantId': instance.applicantId,
    };

PreDOVerification _$PreDOVerificationFromJson(Map<String, dynamic> json) =>
    PreDOVerification(
      cpcRemarks: (json['cpcRemarks'] as List<dynamic>)
          .map((e) => e as String?)
          .toList(),
      recordId: json['recordId'] as String?,
    );

Map<String, dynamic> _$PreDOVerificationToJson(PreDOVerification instance) =>
    <String, dynamic>{
      'cpcRemarks': instance.cpcRemarks,
      'recordId': instance.recordId,
    };
