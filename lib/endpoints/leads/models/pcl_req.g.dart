// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pcl_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PCLRequest _$PCLRequestFromJson(Map<String, dynamic> json) => PCLRequest(
      leadId: json['leadId'] as String,
      contractNo: json['contractNo'] as String,
      empCode: json['empCode'] as String?,
    );

Map<String, dynamic> _$PCLRequestToJson(PCLRequest instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'contractNo': instance.contractNo,
      'empCode': instance.empCode,
    };
