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
      locationId: json['locationId'] as int,
      visitStatus: json['visitStatus'] as String,
    )..lastLogout = json['lastLogout'] as int? ?? 0;

Map<String, dynamic> _$PostLatLongRequestToJson(PostLatLongRequest instance) =>
    <String, dynamic>{
      'longitude': instance.long,
      'latitude': instance.lat,
      'eventType': instance.eventType,
      'locationId': instance.locationId,
      'visitStatus': instance.visitStatus,
      'lastLogout': instance.lastLogout,
    };
