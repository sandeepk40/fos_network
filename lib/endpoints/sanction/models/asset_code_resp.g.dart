// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_code_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetCodeResponse _$AssetCodeResponseFromJson(Map<String, dynamic> json) =>
    AssetCodeResponse(
      success: json['success'] as bool?,
      assetCodes: (json['assetCodes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      status: json['status'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AssetCodeResponseToJson(AssetCodeResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'status': instance.status,
      'assetCodes': instance.assetCodes,
      'errorResponse': instance.errorResponse,
    };
