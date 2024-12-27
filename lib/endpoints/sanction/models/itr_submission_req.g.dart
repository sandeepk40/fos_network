// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'itr_submission_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItrSubmissionReq _$ItrSubmissionReqFromJson(Map<String, dynamic> json) =>
    ItrSubmissionReq(
      customerId: json['customerId'] as String,
      documentId: json['documentId'] as String,
      password: json['password'] as String,
      scanned: json['scanned'] as String,
      pan: json['pan'] as String,
      redirectionUrl: json['redirectionUrl'] as String,
      incomeProofType: json['incomeProofType'] as String,
      modeOfVerification: json['modeOfVerification'] as String,
      isPasswordProtected: json['isPasswordProtected'] as bool,
    );

Map<String, dynamic> _$ItrSubmissionReqToJson(ItrSubmissionReq instance) =>
    <String, dynamic>{
      'scanned': instance.scanned,
      'pan': instance.pan,
      'redirectionUrl': instance.redirectionUrl,
      'customerId': instance.customerId,
      'documentId': instance.documentId,
      'password': instance.password,
      'incomeProofType': instance.incomeProofType,
      'modeOfVerification': instance.modeOfVerification,
      'isPasswordProtected': instance.isPasswordProtected,
    };
