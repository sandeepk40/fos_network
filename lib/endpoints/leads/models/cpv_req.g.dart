// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cpv_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CpvReqModel _$CpvReqModelFromJson(Map<String, dynamic> json) => CpvReqModel(
      entityType: json['entityType'] as String,
      name: json['name'] as String,
      originOfRequest: json['originOfRequest'] as String?,
      mobileNumber: json['mobileNumber'] as String,
      verificationAddress: VerificationAddressReq.fromJson(
          json['verificationAddress'] as Map<String, dynamic>),
      createdBy: json['createdBy'] as String,
      assignedTo: json['assignedTo'] as String,
      isMandatory: json['isMandatory'] as bool,
      isAssigned: json['isAssigned'] as bool?,
      assignerName: json['assignerName'] as String?,
      assignerRemarks: json['assignerRemarks'] as String?,
      assignerContact: json['assignerContact'] as String?,
      assigneeName: json['assigneeName'] as String?,
      assigneeContact: json['assigneeContact'] as String?,
      isReassigned: json['isReassigned'] as bool?,
    );

Map<String, dynamic> _$CpvReqModelToJson(CpvReqModel instance) =>
    <String, dynamic>{
      'entityType': instance.entityType,
      'name': instance.name,
      'mobileNumber': instance.mobileNumber,
      'verificationAddress': instance.verificationAddress,
      'createdBy': instance.createdBy,
      'assignedTo': instance.assignedTo,
      'isMandatory': instance.isMandatory,
      'originOfRequest': instance.originOfRequest,
      'isAssigned': instance.isAssigned,
      'assignerName': instance.assignerName,
      'assignerRemarks': instance.assignerRemarks,
      'assignerContact': instance.assignerContact,
      'assigneeName': instance.assigneeName,
      'assigneeContact': instance.assigneeContact,
      'isReassigned': instance.isReassigned,
    };

VerificationAddressReq _$VerificationAddressReqFromJson(
        Map<String, dynamic> json) =>
    VerificationAddressReq(
      addressType: json['addressType'] as String,
      addressLine1: json['addressLine1'] as String,
      addressLine2: json['addressLine2'] as String,
      addressLine3: json['addressLine3'] as String,
      pincode: json['pincode'] as String,
      city: json['city'] as String,
      taluk: json['taluk'] as String,
      district: json['district'] as String,
      state: json['state'] as String,
    );

Map<String, dynamic> _$VerificationAddressReqToJson(
        VerificationAddressReq instance) =>
    <String, dynamic>{
      'addressType': instance.addressType,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'pincode': instance.pincode,
      'city': instance.city,
      'taluk': instance.taluk,
      'district': instance.district,
      'state': instance.state,
    };
