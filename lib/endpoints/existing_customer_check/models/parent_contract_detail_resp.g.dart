// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parent_contract_detail_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParentContractDetailResp _$ParentContractDetailRespFromJson(
        Map<String, dynamic> json) =>
    ParentContractDetailResp(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : ParentContractResultData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ParentContractDetailRespToJson(
        ParentContractDetailResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

ParentContractResultData _$ParentContractResultDataFromJson(
        Map<String, dynamic> json) =>
    ParentContractResultData(
      customerId: json['customerId'] as String,
      contractNumber: json['contractNumber'] as String,
      customerName: json['customerName'] as String,
      soh: json['soh'] as String,
      numberOfInstalmentPending: json['numberOfInstalmentPending'] as String,
    );

Map<String, dynamic> _$ParentContractResultDataToJson(
        ParentContractResultData instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'contractNumber': instance.contractNumber,
      'soh': instance.soh,
      'numberOfInstalmentPending': instance.numberOfInstalmentPending,
    };

ContractDetails _$ContractDetailsFromJson(Map<String, dynamic> json) =>
    ContractDetails(
      customerId: json['customerId'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      contractNumber: json['contractNumber'] as String? ?? '',
      soh: json['soh'] as String,
      numberOfInstalmentPending:
          (json['numberOfInstalmentPending'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$ContractDetailsToJson(ContractDetails instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'contractNumber': instance.contractNumber,
      'soh': instance.soh,
      'numberOfInstalmentPending': instance.numberOfInstalmentPending,
    };
