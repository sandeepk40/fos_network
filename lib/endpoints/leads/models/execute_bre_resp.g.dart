// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'execute_bre_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExecuteBreOfferResp _$ExecuteBreOfferRespFromJson(Map<String, dynamic> json) =>
    ExecuteBreOfferResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : OfferDataList.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ExecuteBreOfferRespToJson(
        ExecuteBreOfferResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

OfferDataList _$OfferDataListFromJson(Map<String, dynamic> json) =>
    OfferDataList(
      offerList: (json['offerList'] as List<dynamic>)
          .map((e) => OfferData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OfferDataListToJson(OfferDataList instance) =>
    <String, dynamic>{
      'offerList': instance.offerList,
    };
