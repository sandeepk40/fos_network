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
      offlinePeriod: (json['offlinePeriod'] as num).toInt(),
      offlineUsageLockDays: (json['offlineUsageLockDays'] as num).toInt(),
      appVersion: json['appVersion'] as String?,
      buildNumber: json['buildNumber'] as String?,
      isOffline: json['isOffline'] as bool?,
    );

Map<String, dynamic> _$PostLatLongRequestToJson(PostLatLongRequest instance) =>
    <String, dynamic>{
      'longitude': instance.long,
      'latitude': instance.lat,
      'eventType': instance.eventType,
      'eventTime': instance.eventTime,
      'offlinePeriod': instance.offlinePeriod,
      'offlineUsageLockDays': instance.offlineUsageLockDays,
      'isOffline': instance.isOffline,
      'appVersion': instance.appVersion,
      'buildNumber': instance.buildNumber,
    };
