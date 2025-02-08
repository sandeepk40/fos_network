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
      odometerReading: (json['odometerReading'] as num?)?.toInt(),
      userId: json['userId'] as String?,
      leadId: json['leadId'] as String?,
      customerId: json['customerId'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      assetCode: json['assetCode'] as String?,
      assetName: json['assetName'] as String?,
      registrationNumber: json['registrationNumber'] as String?,
      engineNo: json['engineNo'] as String?,
      chassisNo: json['chassisNo'] as String?,
      serialNo: json['serialNo'] as String?,
      applicantId: json['applicantId'] as String?,
      mfgYearMonth: json['mfgYearMonth'] as String?,
      tyreCondition: json['tyreCondition'] as String?,
      bodyCondition: json['bodyCondition'] as String?,
      colour: json['colour'] as String?,
      installationCompleted: json['installationCompleted'] as String?,
      docUploadId: json['docUploadId'] as String?,
      inspectionDocuments: (json['inspectionDocuments'] as List<dynamic>?)
          ?.map((e) => InspectionDocuments.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AssetInspectionDataToJson(
        AssetInspectionData instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'userId': instance.userId,
      'leadId': instance.leadId,
      'customerId': instance.customerId,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'assetCode': instance.assetCode,
      'mfgYearMonth': instance.mfgYearMonth,
      'registrationNumber': instance.registrationNumber,
      'engineNo': instance.engineNo,
      'chassisNo': instance.chassisNo,
      'serialNo': instance.serialNo,
      'assetName': instance.assetName,
      'tyreCondition': instance.tyreCondition,
      'bodyCondition': instance.bodyCondition,
      'colour': instance.colour,
      'installationCompleted': instance.installationCompleted,
      'odometerReading': instance.odometerReading,
      'applicantId': instance.applicantId,
      'docUploadId': instance.docUploadId,
      'inspectionDocuments': instance.inspectionDocuments,
    };

InspectionDocuments _$InspectionDocumentsFromJson(Map<String, dynamic> json) =>
    InspectionDocuments(
      json['documentRefId'] as String?,
      json['documentId'] as String?,
    );

Map<String, dynamic> _$InspectionDocumentsToJson(
        InspectionDocuments instance) =>
    <String, dynamic>{
      'documentRefId': instance.docRefId,
      'documentId': instance.docId,
    };
