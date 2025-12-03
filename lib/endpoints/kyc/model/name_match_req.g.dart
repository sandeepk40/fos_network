// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'name_match_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NameMatchReq _$NameMatchReqFromJson(Map<String, dynamic> json) => NameMatchReq(
      sourceName: json['sourceName'] as String,
      targetName: json['targetName'] as String,
      customerId: json['customerId'] as String?,
    );

Map<String, dynamic> _$NameMatchReqToJson(NameMatchReq instance) =>
    <String, dynamic>{
      'sourceName': instance.sourceName,
      'targetName': instance.targetName,
      'customerId': instance.customerId,
    };
