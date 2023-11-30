// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'no_offer_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoOfferResp _$NoOfferRespFromJson(Map<String, dynamic> json) => NoOfferResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NoOfferRespToJson(NoOfferResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
