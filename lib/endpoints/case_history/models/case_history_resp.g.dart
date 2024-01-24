// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'case_history_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CaseHistortyResp _$CaseHistortyRespFromJson(Map<String, dynamic> json) =>
    CaseHistortyResp(
      data: (json['data'] as List<dynamic>)
          .map((e) => CaseHistoryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    )..status = json['status'] as String;

Map<String, dynamic> _$CaseHistortyRespToJson(CaseHistortyResp instance) =>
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
      comments: (json['comments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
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
