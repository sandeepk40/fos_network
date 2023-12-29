// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationReq _$LocationReqFromJson(Map<String, dynamic> json) => LocationReq(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      eventType: json['eventType'] as String,
      locationId: json['locationId'] as int,
      visitStatus: json['visitStatus'] as String,
    );

Map<String, dynamic> _$LocationReqToJson(LocationReq instance) =>
    <String, dynamic>{
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'eventType': instance.eventType,
      'locationId': instance.locationId,
      'visitStatus': instance.visitStatus,
    };
