// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apigee_access_token_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApigeeAccessTokenResp _$ApigeeAccessTokenRespFromJson(
        Map<String, dynamic> json) =>
    ApigeeAccessTokenResp(
      (json['refresh_token_expires_in'] as num).toInt(),
      json['id_token'] as String,
      json['token_type'] as String,
      json['issued_at'] as String,
      json['access_token'] as String,
      json['application_name'] as String,
      json['scope'] as String,
      (json['expires_in'] as num).toDouble(),
      json['refresh_count'] as String,
      json['status'] as String,
    );

Map<String, dynamic> _$ApigeeAccessTokenRespToJson(
        ApigeeAccessTokenResp instance) =>
    <String, dynamic>{
      'refresh_token_expires_in': instance.refreshTokenExpiry,
      'id_token': instance.idToken,
      'token_type': instance.tokenType,
      'issued_at': instance.issuedAt,
      'access_token': instance.accessToken,
      'application_name': instance.applicationName,
      'scope': instance.scope,
      'expires_in': instance.expiresIn,
      'refresh_count': instance.refreshCount,
      'status': instance.status,
    };
