// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_payout_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavePayoutiDetailsResp _$SavePayoutiDetailsRespFromJson(
        Map<String, dynamic> json) =>
    SavePayoutiDetailsResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SavePayoutiDetailsRespToJson(
        SavePayoutiDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
