// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_verify_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KycVerifyReq _$KycVerifyReqFromJson(Map<String, dynamic> json) => KycVerifyReq(
      panNumber: json['panNumber'] as String,
      customerId: json['customerId'] as String,
      firstName: json['firstName'] as String? ?? "",
      lastName: json['lastName'] as String? ?? "",
      nameOnConsent: json['nameOnConsent'] as String? ?? "",
      dob: json['dob'] as String? ?? "",
      nameOnPan: json['nameOnPan'] as String? ?? "",
    );

Map<String, dynamic> _$KycVerifyReqToJson(KycVerifyReq instance) =>
    <String, dynamic>{
      'panNumber': instance.panNumber,
      'customerId': instance.customerId,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'nameOnConsent': instance.nameOnConsent,
      'dob': instance.dob,
      'nameOnPan': instance.nameOnPan,
    };
