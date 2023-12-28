// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationReq _$LocationReqFromJson(Map<String, dynamic> json) => LocationReq(
      lat: (json['latitude'] as num).toDouble(),
      long: (json['longitude'] as num).toDouble(),
      eventType: json['eventType'] as String,
      locationId: json['locationId'] as int,
      visitStatus: json['visitStatus'] as String,
    );

Map<String, dynamic> _$LocationReqToJson(LocationReq instance) =>
    <String, dynamic>{
      'longitude': instance.long,
      'latitude': instance.lat,
      'eventType': instance.eventType,
      'locationId': instance.locationId,
      'visitStatus': instance.visitStatus,
    };
