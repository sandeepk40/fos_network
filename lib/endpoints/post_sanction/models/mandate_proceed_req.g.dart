// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mandate_proceed_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MandateProceedReq _$MandateProceedReqFromJson(Map<String, dynamic> json) =>
    MandateProceedReq(
      pdc: json['pdc'] as String,
      spdc: json['spdc'] as String,
      chequeNumber: json['chequeNumber'] as String?,
      defferredDocuments: (json['deferredDocuments'] as List<dynamic>?)
          ?.map((e) => DefferredDocuments.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MandateProceedReqToJson(MandateProceedReq instance) =>
    <String, dynamic>{
      'pdc': instance.pdc,
      'spdc': instance.spdc,
      'chequeNumber': instance.chequeNumber,
      'deferredDocuments': instance.defferredDocuments,
    };

DefferredDocuments _$DefferredDocumentsFromJson(Map<String, dynamic> json) =>
    DefferredDocuments(
      deferralTillDate: json['deferralTillDate'] as String,
      docReferenceId: json['docReferenceId'] as String,
      reason: json['reason'] as String,
      comments: json['comments'] as String,
      approval: json['approval'] as String,
      countOfPdcsUploaded: (json['countOfPdcsUploaded'] as num).toInt(),
    );

Map<String, dynamic> _$DefferredDocumentsToJson(DefferredDocuments instance) =>
    <String, dynamic>{
      'deferralTillDate': instance.deferralTillDate,
      'docReferenceId': instance.docReferenceId,
      'reason': instance.reason,
      'comments': instance.comments,
      'approval': instance.approval,
      'countOfPdcsUploaded': instance.countOfPdcsUploaded,
    };
