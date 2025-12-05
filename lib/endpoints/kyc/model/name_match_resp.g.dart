// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'name_match_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NameMatchResp _$NameMatchRespFromJson(Map<String, dynamic> json) =>
    NameMatchResp(
      matchPercentage: json['matchPercentage'] as String?,
      isMatched: json['isMatched'] as bool?,
      consentName: json['consentName'] as String?,
      ekycName: json['ekycName'] as String?,
      status: json['status'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$NameMatchRespToJson(NameMatchResp instance) =>
    <String, dynamic>{
      'matchPercentage': instance.matchPercentage,
      'isMatched': instance.isMatched,
      'consentName': instance.consentName,
      'ekycName': instance.ekycName,
      'status': instance.status,
      'message': instance.message,
    };
