// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mandate_proceed_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MandateProceedReq _$MandateProceedReqFromJson(Map<String, dynamic> json) =>
    MandateProceedReq(
      applicationId: json['applicationId'] as String,
      pdc: json['pdc'] as String,
      spdc: json['spdc'] as String,
    );

Map<String, dynamic> _$MandateProceedReqToJson(MandateProceedReq instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'pdc': instance.pdc,
      'spdc': instance.spdc,
    };
