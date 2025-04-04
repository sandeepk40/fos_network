// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_sync_request_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MasterSyncRequestParams _$MasterSyncRequestParamsFromJson(
        Map<String, dynamic> json) =>
    MasterSyncRequestParams(
      verticalCode: json['verticalCode'] as String?,
      branchCode: (json['branchCode'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      syncDynamicMaster: json['syncDynamicMaster'] as bool? ?? true,
    );

Map<String, dynamic> _$MasterSyncRequestParamsToJson(
        MasterSyncRequestParams instance) =>
    <String, dynamic>{
      'verticalCode': instance.verticalCode,
      'branchCode': instance.branchCode,
      'syncDynamicMaster': instance.syncDynamicMaster,
    };
