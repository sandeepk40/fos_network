// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_verification_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressVerificationResp _$AddressVerificationRespFromJson(
        Map<String, dynamic> json) =>
    AddressVerificationResp(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddressVerificationRespToJson(
        AddressVerificationResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      entityType: json['entityType'] as String?,
      name: json['name'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      verificationAddress: json['verificationAddress'] == null
          ? null
          : VerificationAddress.fromJson(
              json['verificationAddress'] as Map<String, dynamic>),
      createdBy: json['createdBy'] as String?,
      assignedTo: json['assignedTo'] as String?,
      cpvId: json['cpvId'] as String?,
      cpvTaskStatus: json['cpvTaskStatus'] as String?,
      isMandatory: json['isMandatory'] as bool?,
      isAssigned: json['isAssigned'] as bool?,
      isReassigned: json['isReassigned'] as bool?,
      assignerName: json['assignerName'] as String?,
      assignerRemarks: json['assignerRemarks'] as String?,
      assignerContact: json['assignerContact'] as String?,
      assigneeName: json['assigneeName'] as String?,
      assigneeContact: json['assigneeContact'] as String?,
      originOfRequest: json['originOfRequest'] as String?,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'entityType': instance.entityType,
      'name': instance.name,
      'mobileNumber': instance.mobileNumber,
      'verificationAddress': instance.verificationAddress,
      'createdBy': instance.createdBy,
      'assignedTo': instance.assignedTo,
      'cpvId': instance.cpvId,
      'cpvTaskStatus': instance.cpvTaskStatus,
      'isMandatory': instance.isMandatory,
      'isAssigned': instance.isAssigned,
      'isReassigned': instance.isReassigned,
      'assignerName': instance.assignerName,
      'assignerRemarks': instance.assignerRemarks,
      'assignerContact': instance.assignerContact,
      'assigneeName': instance.assigneeName,
      'assigneeContact': instance.assigneeContact,
      'originOfRequest': instance.originOfRequest,
    };

VerificationAddress _$VerificationAddressFromJson(Map<String, dynamic> json) =>
    VerificationAddress(
      addressType: json['addressType'] as String?,
      addressLine1: json['addressLine1'] as String?,
      addressLine2: json['addressLine2'] as String?,
      addressLine3: json['addressLine3'] as String?,
      pincode: json['pincode'] as String?,
      city: json['city'] as String?,
      taluk: json['taluk'] as String?,
      district: json['district'] as String?,
      state: json['state'] as String?,
    );

Map<String, dynamic> _$VerificationAddressToJson(
        VerificationAddress instance) =>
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
