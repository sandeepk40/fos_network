// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vahan_verify_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VahanVerifyReq _$VahanVerifyReqFromJson(Map<String, dynamic> json) =>
    VahanVerifyReq(
      data: VahanRCNOReq.fromJson(json['data'] as Map<String, dynamic>),
      taskId: json['task_id'] as String,
      groupId: json['group_id'] as String,
    );

Map<String, dynamic> _$VahanVerifyReqToJson(VahanVerifyReq instance) =>
    <String, dynamic>{
      'data': instance.data,
      'task_id': instance.taskId,
      'group_id': instance.groupId,
    };

VahanRCNOReq _$VahanRCNOReqFromJson(Map<String, dynamic> json) => VahanRCNOReq(
      rcNumber: json['rc_number'] as String,
    );

Map<String, dynamic> _$VahanRCNOReqToJson(VahanRCNOReq instance) =>
    <String, dynamic>{
      'rc_number': instance.rcNumber,
    };
