// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'residential_detail_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResidentialDetailReq _$ResidentialDetailReqFromJson(
        Map<String, dynamic> json) =>
    ResidentialDetailReq(
      customerId: json['customerId'] as String?,
      addressType: json['addressType'] as String?,
      residenceType: json['residenceType'] as String?,
      residenceStability: json['residenceStability'] as bool?,
    );

Map<String, dynamic> _$ResidentialDetailReqToJson(
        ResidentialDetailReq instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'addressType': instance.addressType,
      'residenceType': instance.residenceType,
      'residenceStability': instance.residenceStability,
    };
