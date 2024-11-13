// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_inspection_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetInspectionResp _$AssetInspectionRespFromJson(Map<String, dynamic> json) =>
    AssetInspectionResp(
      status: json['status'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : AssetInspectionData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AssetInspectionRespToJson(
        AssetInspectionResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

AssetInspectionData _$AssetInspectionDataFromJson(Map<String, dynamic> json) =>
    AssetInspectionData(
      applicationId: json['applicationId'] as String?,
      assetName: json['assetName'] as String?,
      registrationNumber: json['registrationNumber'] as String?,
      engineNo: json['engineNo'] as String?,
      chassisNo: json['chassisNo'] as String?,
      serialNumber: json['serialNumber'] as String?,
      mfgYearMonth: json['mfgYearMonth'] as String?,
      tyreCondition: json['tyreCondition'] as String?,
      colour: json['colour'] as String?,
    );

Map<String, dynamic> _$AssetInspectionDataToJson(
        AssetInspectionData instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'mfgYearMonth': instance.mfgYearMonth,
      'registrationNumber': instance.registrationNumber,
      'engineNo': instance.engineNo,
      'chassisNo': instance.chassisNo,
      'serialNumber': instance.serialNumber,
      'assetName': instance.assetName,
      'tyreCondition': instance.tyreCondition,
      'colour': instance.colour,
    };
