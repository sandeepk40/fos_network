// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentback_comments_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SentbackCommentsReq _$SentbackCommentsReqFromJson(Map<String, dynamic> json) =>
    SentbackCommentsReq(
      type: json['type'] as String,
      comments: json['comments'] as String,
    );

Map<String, dynamic> _$SentbackCommentsReqToJson(
        SentbackCommentsReq instance) =>
    <String, dynamic>{
      'type': instance.type,
      'comments': instance.comments,
    };
