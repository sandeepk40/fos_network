// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generate_access_token_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenerateAccessTokenResp _$GenerateAccessTokenRespFromJson(
        Map<String, dynamic> json) =>
    GenerateAccessTokenResp(
      (json['refresh_token_expires_in'] as num).toInt(),
      json['refresh_token'] as String,
      (json['expires_in'] as num).toInt(),
      json['access_token'] as String,
      json['id_token'] as String,
    )
      ..refreshTokenIssuedAt = json['refresh_token_issued_at'] as String
      ..accessTokenIssuedAt = json['issued_at'] as String;

Map<String, dynamic> _$GenerateAccessTokenRespToJson(
        GenerateAccessTokenResp instance) =>
    <String, dynamic>{
      'refresh_token_expires_in': instance.refreshTokenExpiry,
      'refresh_token': instance.refreshToken,
      'refresh_token_issued_at': instance.refreshTokenIssuedAt,
      'expires_in': instance.accessTokenExpiry,
      'access_token': instance.accessToken,
      'issued_at': instance.accessTokenIssuedAt,
      'id_token': instance.idToken,
    };
