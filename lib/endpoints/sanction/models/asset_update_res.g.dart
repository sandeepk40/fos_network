// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_update_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetUpdateRes _$AssetUpdateResFromJson(Map<String, dynamic> json) =>
    AssetUpdateRes(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AssetUpdateResToJson(AssetUpdateRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
