// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offer_select_save_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfferSelectSaveResp _$OfferSelectSaveRespFromJson(Map<String, dynamic> json) =>
    OfferSelectSaveResp(
      json['status'] as String,
      json['errorCode'] as String?,
      json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OfferSelectSaveRespToJson(
        OfferSelectSaveResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
