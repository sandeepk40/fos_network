// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_vahan_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyVahanReq _$VerifyVahanReqFromJson(Map<String, dynamic> json) =>
    VerifyVahanReq(
      vehicleRegistrationNumber: json['vehicleRegistrationNumber'] as String,
      leadId: json['leadId'] as String,
      isGcpUpload: json['isGcpUpload'] as bool?,
    );

Map<String, dynamic> _$VerifyVahanReqToJson(VerifyVahanReq instance) =>
    <String, dynamic>{
      'vehicleRegistrationNumber': instance.vehicleRegistrationNumber,
      'leadId': instance.leadId,
      'isGcpUpload': instance.isGcpUpload,
    };
