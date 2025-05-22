// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'case_history_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CaseHistoryResp _$CaseHistoryRespFromJson(Map<String, dynamic> json) =>
    CaseHistoryResp(
      data: (json['data'] as List<dynamic>)
          .map((e) => CaseHistoryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    )..status = json['status'] as String;

Map<String, dynamic> _$CaseHistoryRespToJson(CaseHistoryResp instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

CaseHistoryItem _$CaseHistoryItemFromJson(Map<String, dynamic> json) =>
    CaseHistoryItem(
      checkpoint: json['checkpoint'] as String,
      status: json['status'] as String,
      dateTime: json['dateTime'] as String?,
      type: json['type'] as String?,
      user: json['user'] as String?,
      comments: json['comments'] == null
          ? null
          : Comments.fromJson(json['comments'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CaseHistoryItemToJson(CaseHistoryItem instance) =>
    <String, dynamic>{
      'checkpoint': instance.checkpoint,
      'status': instance.status,
      'dateTime': instance.dateTime,
      'type': instance.type,
      'user': instance.user,
      'comments': instance.comments,
    };

Comments _$CommentsFromJson(Map<String, dynamic> json) => Comments(
      tvrRemarksComments: (json['tvrRemarks'] as List<dynamic>?)
          ?.map((e) => TVRRemarksComments.fromJson(e as Map<String, dynamic>))
          .toList(),
      preDoVerifications: json['preDoVerifications'] == null
          ? null
          : PreDOVerifications.fromJson(
              json['preDoVerifications'] as Map<String, dynamic>),
      caseHistoryComments: (json['caseHistoryComments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      disbursementRemark: json['disbursementRemark'] == null
          ? null
          : DisbursementRemark.fromJson(
              json['disbursementRemark'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CommentsToJson(Comments instance) => <String, dynamic>{
      'tvrRemarks': instance.tvrRemarksComments,
      'preDoVerifications': instance.preDoVerifications,
      'caseHistoryComments': instance.caseHistoryComments,
      'disbursementRemark': instance.disbursementRemark,
    };

TVRRemarksComments _$TVRRemarksCommentsFromJson(Map<String, dynamic> json) =>
    TVRRemarksComments(
      remarks:
          (json['remarks'] as List<dynamic>).map((e) => e as String).toList(),
      applicantId: json['applicantId'] as String?,
      sectionName: json['sectionName'] as String?,
    );

Map<String, dynamic> _$TVRRemarksCommentsToJson(TVRRemarksComments instance) =>
    <String, dynamic>{
      'remarks': instance.remarks,
      'applicantId': instance.applicantId,
      'sectionName': instance.sectionName,
    };

PreDOVerifications _$PreDOVerificationsFromJson(Map<String, dynamic> json) =>
    PreDOVerifications(
      cpcRemarks: (json['cpcRemarks'] as List<dynamic>)
          .map((e) => e as String?)
          .toList(),
    );

Map<String, dynamic> _$PreDOVerificationsToJson(PreDOVerifications instance) =>
    <String, dynamic>{
      'cpcRemarks': instance.cpcRemarks,
    };

DisbursementRemark _$DisbursementRemarkFromJson(Map<String, dynamic> json) =>
    DisbursementRemark(
      cpcRemarks: (json['cpcRemarks'] as List<dynamic>)
          .map((e) => e as String?)
          .toList(),
    );

Map<String, dynamic> _$DisbursementRemarkToJson(DisbursementRemark instance) =>
    <String, dynamic>{
      'cpcRemarks': instance.cpcRemarks,
    };
