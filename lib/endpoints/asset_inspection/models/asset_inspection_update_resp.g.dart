// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_inspection_update_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetInspectionUpdateResp _$AssetInspectionUpdateRespFromJson(
        Map<String, dynamic> json) =>
    AssetInspectionUpdateResp(
      status: json['status'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AssetInspectionUpdateRespToJson(
        AssetInspectionUpdateResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
