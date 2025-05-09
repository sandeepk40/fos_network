import "package:json_annotation/json_annotation.dart";

part "post_lat_long_request.g.dart";

@JsonSerializable()
class PostLatLongRequest {
  @JsonKey(name: "longitude")
  late double long;

  @JsonKey(name: "latitude")
  late double lat;

  @JsonKey(name: "eventType")
  late String eventType;

  @JsonKey(name: "eventTime")
  late String eventTime;

  @JsonKey(name: "offlinePeriod")
  late int offlinePeriod;

  @JsonKey(name: "offlineUsageLockDays")
  late int offlineUsageLockDays;

  @JsonKey(name: "isOffline")
  late bool? isOffline;

  @JsonKey(name: "appVersion")
  late String? appVersion;

  @JsonKey(name: "buildNumber")
  late String? buildNumber;

  PostLatLongRequest(
      {required this.lat,
      required this.long,
      required this.eventType,
      required this.eventTime,
      required this.offlinePeriod,
      required this.offlineUsageLockDays,
      required this.appVersion,
      required this.buildNumber,
      this.isOffline});

  factory PostLatLongRequest.fromJson(Map<String, dynamic> json) =>
      _$PostLatLongRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostLatLongRequestToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostLatLongRequest &&
          runtimeType == other.runtimeType &&
          lat == other.lat &&
          long == other.long &&
          eventType == other.eventType &&
          eventTime == other.eventTime;

  @override
  int get hashCode =>
      lat.hashCode ^ long.hashCode ^ eventType.hashCode ^ eventTime.hashCode;
}
