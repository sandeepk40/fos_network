// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ta_adjustment_proceed_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaAdjustmentProceedReq _$TaAdjustmentProceedReqFromJson(
        Map<String, dynamic> json) =>
    TaAdjustmentProceedReq(
      disbursementType: json['disbursementType'] as String,
      comment: json['comment'] as String,
    );

Map<String, dynamic> _$TaAdjustmentProceedReqToJson(
        TaAdjustmentProceedReq instance) =>
    <String, dynamic>{
      'disbursementType': instance.disbursementType,
      'comment': instance.comment,
    };
