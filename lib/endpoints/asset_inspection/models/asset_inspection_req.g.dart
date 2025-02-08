// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_inspection_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetInspectionReq _$AssetInspectionReqFromJson(Map<String, dynamic> json) =>
    AssetInspectionReq(
      registrationNumber: json['registrationNumber'] as String?,
      engineNo: json['engineNo'] as String?,
      chassisNo: json['chassisNo'] as String?,
      serialNumber: json['serialNumber'] as String?,
      bodyCondition: json['bodyCondition'] as String?,
      tyreCondition: json['tyreCondition'] as String?,
      colour: json['colour'] as String?,
      documentUploadId: json['documentUploadId'] as String?,
      odometerReading: json['odometerReading'] as String?,
      installationCompleted: json['installationCompleted'] as String?,
    );

Map<String, dynamic> _$AssetInspectionReqToJson(AssetInspectionReq instance) =>
    <String, dynamic>{
      'registrationNumber': instance.registrationNumber,
      'documentUploadId': instance.documentUploadId,
      'engineNo': instance.engineNo,
      'chassisNo': instance.chassisNo,
      'serialNumber': instance.serialNumber,
      'bodyCondition': instance.bodyCondition,
      'odometerReading': instance.odometerReading,
      'tyreCondition': instance.tyreCondition,
      'colour': instance.colour,
      'installationCompleted': instance.installationCompleted,
    };
