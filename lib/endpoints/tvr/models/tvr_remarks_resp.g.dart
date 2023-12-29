// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tvr_remarks_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TVRRemarksResp _$TVRRemarksRespFromJson(Map<String, dynamic> json) =>
    TVRRemarksResp(
      status: json['status'] as String,
      data: TVRResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TVRRemarksRespToJson(TVRRemarksResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

TVRResponseData _$TVRResponseDataFromJson(Map<String, dynamic> json) =>
    TVRResponseData(
      tvrRemarks: (json['tvrRemarks'] as List<dynamic>)
          .map((e) => TVRRemarks.fromJson(e as Map<String, dynamic>))
          .toList(),
      date: json['date'] as String,
    );

Map<String, dynamic> _$TVRResponseDataToJson(TVRResponseData instance) =>
    <String, dynamic>{
      'tvrRemarks': instance.tvrRemarks,
      'date': instance.date,
    };

TVRRemarks _$TVRRemarksFromJson(Map<String, dynamic> json) => TVRRemarks(
      notVerified: (json['notVerified'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      applicantId: json['applicantId'] ?? "" as String,
    );

Map<String, dynamic> _$TVRRemarksToJson(TVRRemarks instance) =>
    <String, dynamic>{
      'notVerified': instance.notVerified,
      'applicantId': instance.applicantId,
    };
