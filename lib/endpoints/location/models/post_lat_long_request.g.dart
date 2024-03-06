// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_lat_long_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostLatLongRequest _$PostLatLongRequestFromJson(Map<String, dynamic> json) =>
    PostLatLongRequest(
      lat: (json['latitude'] as num).toDouble(),
      long: (json['longitude'] as num).toDouble(),
      eventType: json['eventType'] as String,
      eventTime: json['eventTime'] as String,
    );

Map<String, dynamic> _$PostLatLongRequestToJson(PostLatLongRequest instance) =>
    <String, dynamic>{
      'longitude': instance.long,
      'latitude': instance.lat,
      'eventType': instance.eventType,
      'eventTime': instance.eventTime,
    };
