// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_comments_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddCommentsResp _$AddCommentsRespFromJson(Map<String, dynamic> json) =>
    AddCommentsResp(
      status: json['status'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddCommentsRespToJson(AddCommentsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
