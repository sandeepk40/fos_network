// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'opc_submit_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OPCSubmitReq _$OPCSubmitReqFromJson(Map<String, dynamic> json) => OPCSubmitReq(
      userId: json['userId'] as String,
      isConsentProvided: json['isConsentProvided'] as String,
      latitude: json['latitude'] as String,
      longitude: json['longitude'] as String,
      sourceIpAddress: json['sourceIpAddress'] as String,
      consentVersion: json['consentVersion'] as String,
    );

Map<String, dynamic> _$OPCSubmitReqToJson(OPCSubmitReq instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'isConsentProvided': instance.isConsentProvided,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'sourceIpAddress': instance.sourceIpAddress,
      'consentVersion': instance.consentVersion,
    };
