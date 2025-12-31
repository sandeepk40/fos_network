// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dmsdocumentrequest.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DmsDocumentRequest _$DmsDocumentRequestFromJson(Map<String, dynamic> json) =>
    DmsDocumentRequest(
      ngoGetDocumentBdo: json['NGOGetDocumentBDO'] == null
          ? null
          : NgoGetDocumentBdo.fromJson(
              json['NGOGetDocumentBDO'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DmsDocumentRequestToJson(DmsDocumentRequest instance) =>
    <String, dynamic>{
      'NGOGetDocumentBDO': instance.ngoGetDocumentBdo,
    };

NgoGetDocumentBdo _$NgoGetDocumentBdoFromJson(Map<String, dynamic> json) =>
    NgoGetDocumentBdo(
      cabinetName: json['cabinetName'] as String?,
      docIndex: json['docIndex'] as String?,
      siteId: json['siteId'] as String?,
      volumeId: json['volumeId'] as String?,
      passAlgoType: json['passAlgoType'] as String?,
    );

Map<String, dynamic> _$NgoGetDocumentBdoToJson(NgoGetDocumentBdo instance) =>
    <String, dynamic>{
      'cabinetName': instance.cabinetName,
      'docIndex': instance.docIndex,
      'siteId': instance.siteId,
      'volumeId': instance.volumeId,
      'passAlgoType': instance.passAlgoType,
    };
